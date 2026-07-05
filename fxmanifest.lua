fx_version 'cerulean'
game 'gta5'

description 'FG Carplate'
author 'Faltix'
version '1.0.0'

server_scripts {
    '@mysql-async/lib/MySQL.lua',
    'server.lua'
}

client_scripts {
    'client.lua',
	'config.lua'
}


ui_page 'html/index.html'

files {
    'html/index.html',
    'html/style.css',
    'html/script.js',
    'html/*.png',
    'html/*.jpg',
    'html/*.ttf'
}
