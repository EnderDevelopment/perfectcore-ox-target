fx_version 'cerulean'
game 'gta5'

author 'EnderDevelopment'
description 'PerfectDumpster - Dumpster diving with ox_target and red themed UI'
version '1.0.0'

lua54 'yes'

shared_scripts {
    '@qb-core/shared/locale.lua',
    'config.lua'
}

client_scripts {
    'client.lua'
}

server_scripts {
    'server.lua'
}

ui_page 'html/index.html'

files {
    'html/index.html',
    'html/style.css',
    'html/script.js'
}

dependencies {
    'qb-core',
    'ox_target'
}
