            #language: pt

            Funcionalidade: Configurar produto
            Como cliente da Ebac-Shop
            Quero configurar meu produto de acordo com tamanho, gosto e escolher quantidade
            Para depois inserir no carrinho

            Contexto:
            Dado que eu acesse a pagina de um produto da EBAC-SHOP

            Cenario: Adicionar produto com todas as seleções preenchidas
            Dado que eu adicione o tamanho "M"
            E a quantidade "2"
            E a cor "Red"
            Quando eu adicionar o produto ao carrinho
            Então o produto deve ser exibido no carrinho

            Esquema do Cenario: Impedir adição sem seleção obrigatoria
            Dado que eu selecione o tamanho "<tamanho>"
            E a cor "<Red>"
            E a quantidade "<quantidade>"
            Quando eu adicionar o produto no carrinho
            Então o produto não deve ser adicionado ao carrinho
            E deve exibir a mensagem de alerta "<mensagem>"

            Exemplos:
            | tamanho | cor  | quantidade | mensagem             |
            | L       | Red  |            | Informe a quantidade |
            | M       |      | 3          | Selecione a cor      |
            |         | Blue | 2          | selecione o tamanho  |

            Cenario: Permitir apenas 10 produtos por venda
            Dado que eu adicionei 10 produtos
            Quando eu selecionar o tamanho "M"
            E a cor "Red"
            E a quantidade "<quantidade>"
            E adicionar o produto no carrinho
            Então o produto deve ser exibido no carrinho com a quantidade "<quantidade>"

            Exemplos:
            | quantidade |
            | 1          |
            | 9          |
            | 10         |

            Esquema do Cenario: Impedir mais de 10 produtos por venda
            Quando eu selecionar o tamanho "M"
            E a cor "Red"
            E a quantidade "<quantidade>"
            E adicionar o produto no carrinho
            Então o produto não deve ser adicionado ao carrinho
            E deve exibir a mensagem de alerta "Permitido apenas 10 produtos por venda"

            Exemplos:
            | quantidade |
            | 11         |
            | 20         |

            Cenario: Botao de limpar volta ao estado original
            Quando eu selecionar o tamanho "M"
            E a cor "Red"
            E a quantidade "2"
            E clicar em "Limpar"
            Então todas as opções devem ser desmarcadas e quantidade no valor inicial

