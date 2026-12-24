<?php
// Copyright 2026 The InCentru owners
// SPDX-License-Identifier: Apache-2.0
//
// Adds the sample data and the webservice keys start.sh describes, and prints what the tests need.

require '/var/www/html/config/config.inc.php';
$context = Context::getContext();
$context->employee = new Employee(1);
$context->currency = Currency::getDefaultCurrency();
Configuration::updateValue('PS_WEBSERVICE', 1);
Configuration::updateValue('PS_MAIL_METHOD', 3); // never send an email

function out($name, $value) { echo "PRESTASHOP_$name=$value\n"; }

function key_for($description, $permissions) {
    $key = new WebserviceKey();
    $key->key = strtoupper(bin2hex(random_bytes(16)));
    $key->description = $description;
    $key->active = 1;
    $key->add();
    WebserviceKey::setPermissionForAccount($key->id, $permissions);
    return $key->key;
}

$reads = ['orders', 'order_states', 'order_histories', 'order_carriers', 'carriers', 'customers', 'addresses', 'countries',
    'currencies', 'products', 'combinations', 'stock_availables', 'specific_prices', 'cart_rules', 'customer_threads',
    'customer_messages', 'employees', 'groups', 'languages',
    'product_option_values'];
$writes = ['order_histories' => ['POST'], 'order_carriers' => ['PATCH'], 'stock_availables' => ['PATCH'], 'products' => ['PATCH'],
    'specific_prices' => ['POST', 'DELETE'], 'customers' => ['POST', 'PATCH'], 'cart_rules' => ['POST', 'PATCH'],
    'employees' => ['POST', 'PUT']];
$read = array_fill_keys($reads, ['GET' => 1]);
$all = $read;
foreach ($writes as $resource => $methods) {
    foreach ($methods as $method) {
        $all[$resource][$method] = 1;
    }
}
out('KEY', key_for('everything', $all));
out('READ_KEY', key_for('read', $read));
out('ORDERS_KEY', key_for('orders', ['orders' => ['GET' => 1]]));

$ben = new Employee();
$ben->firstname = 'Ben';
$ben->lastname = 'Sample';
$ben->email = 'ben.sample@example.org';
$ben->passwd = Tools::hash(bin2hex(random_bytes(12)));
$ben->id_profile = 4;
$ben->id_lang = 1;
$ben->default_tab = 1;
$ben->active = true;
$ben->add();
out('BEN_ID', $ben->id);

$ann = new Customer();
$ann->firstname = 'Ann';
$ann->lastname = 'Example';
$ann->email = 'ann.example@example.org';
$ann->passwd = Tools::hash(bin2hex(random_bytes(12)));
$ann->id_default_group = 3;
$ann->active = true;
$ann->add();
$ann->updateGroup([3]);
out('ANN_ID', $ann->id);

// The product without combinations that the tests change, almost out of stock.
$product = (int) Db::getInstance()->getValue('SELECT p.id_product FROM ' . _DB_PREFIX_ . 'product p LEFT JOIN ' . _DB_PREFIX_
    . 'product_attribute a ON a.id_product = p.id_product WHERE a.id_product IS NULL AND p.active = 1 AND p.is_virtual = 0 ORDER BY p.id_product');
StockAvailable::setQuantity($product, 0, 2);
out('PRODUCT_ID', $product);
out('PRODUCT_REFERENCE', Db::getInstance()->getValue('SELECT reference FROM ' . _DB_PREFIX_ . 'product WHERE id_product = ' . $product));

// The first demo order is paid now, and is ten days old.
$history = new OrderHistory();
$history->id_order = 1;
$history->id_employee = 1;
$history->changeIdOrderState((int) Configuration::get('PS_OS_PAYMENT'), 1);
$history->add();
$then = date('Y-m-d H:i:s', time() - 10 * 86400);
Db::getInstance()->update('orders', ['date_add' => $then], 'id_order = 1');
Db::getInstance()->update('order_history', ['date_add' => $then], 'id_order = 1');
out('ORDER_REFERENCE', Db::getInstance()->getValue('SELECT reference FROM ' . _DB_PREFIX_ . 'orders WHERE id_order = 1'));

$voucher = new CartRule();
$voucher->name = [1 => 'Welcome'];
$voucher->code = 'WELCOME5';
$voucher->date_from = date('Y-m-d 00:00:00');
$voucher->date_to = date('Y-m-d 23:59:59', time() + 365 * 86400);
$voucher->quantity = 100;
$voucher->quantity_per_user = 1;
$voucher->reduction_percent = 5;
$voucher->active = true;
$voucher->add();
out('VOUCHER_ID', $voucher->id);

$thread = new CustomerThread();
$thread->id_shop = 1;
$thread->id_lang = 1;
$thread->id_contact = 1;
$thread->id_customer = $ann->id;
$thread->email = $ann->email;
$thread->status = 'open';
$thread->token = Tools::passwdGen(12);
$thread->add();
$message = new CustomerMessage();
$message->id_customer_thread = $thread->id;
$message->message = 'When does my order arrive?';
$message->add();
out('THREAD_ID', $thread->id);
out('DONE', 1);
