#!/bin/sh
#==========================| FUNÇÕES
CREATE_PKG() {
  pkg_name="$1" # Recebendo o nome do pacote

  if tar -cvf "../${pkg_name}.tar" .; then
    printf '%s\n' "Pacote criado com sucesso: ${pkg_name}.tar"
    return 0
  else
    printf '%s\n' "Erro ao criar o pacote"
    exit 1
  fi
}

#==========================| INICIO

case "$1" in
  create|-c)
    shift # Remove o primeiro argumento para pegar o nome do pacote

    if [ -z "$1" ]; then
      printf '%s\n' "Você precisa fornecer um nome do pacote."
      exit 1
    fi

    CREATE_PKG "$1" # Chamando função corretamente
    ;;
esac
