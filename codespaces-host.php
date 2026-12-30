<?php
$adres = wp_parse_url( get_option( 'home' ) );
$_SERVER['HTTP_HOST'] = $adres['host'] . ( isset( $adres['port'] ) ? ':' . $adres['port'] : '' );
