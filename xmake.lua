add_rules("mode.debug", "mode.release")

-- Dependencias (ajusta versiones si es necesario)
add_requires("json-c", "sqlite3", "openssl")

-- Herramienta para generar clave DB
target("gendbkey")
    set_kind("binary")
    add_files("source/gen_db_key.c")

-- Servidor principal
target("server")  -- Lo llamo "server" para claridad (puedes renombrar a "hubbergram" o "telegram_clone")
    set_kind("binary")
    add_files(
        "source/server.c",
        "source/api.c",
        "source/database.c",
        "source/auth.c",
        "source/db_security.c"
    )
    add_includedirs("include")
    add_packages("json-c", "sqlite3", "openssl")

-- Cliente CLI
target("cli_client")
    set_kind("binary")
    add_files("cli_client.c")
    add_packages("json-c", "openssl")  
    add_includedirs("include")

-- Opcional: target phony para construir todo
target("all")
    set_kind("phony")
    add_deps("gendbkey", "server", "cli_client")