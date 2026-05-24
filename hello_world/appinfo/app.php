<?php
/** @var \OCP\L10N\IL10N $l */
$l = \OCP\Server::get(\OCP\L10N\IL10N::class)->get('hello_world');

\OCP\Server::get(\OCP\NavigationManager::class)->add([
    'id' => 'hello_world',
    'order' => 10,
    'href' => \OCP\Server::get(\OCP\ITURLGenerator::class)->linkToRoute('hello_world.page.index'),
    'icon' => \OCP\Server::get(\OCP\ITURLGenerator::class)->imagePath('hello_world', 'app.svg'),
    'name' => 'Hello World',
]);
