            #languge: pt

            Funcionalidade: Login na Plataforma
            como cliente da EBAC-SHOP
            Quero fazer login na Plataforma
            Para visualizar meus pedidos

            Contexto:
            Dado que eu acesse a pagina de login da EBAC-SHOP

            Cenario: Autenticação Valida
            Quando eu digitar o usuario "mirella@ebac.com"
            E a senha "Ebac@123"
            Então devo ser direcionado para a tela de checkout

            Esquema do Cenario: Autenticação com dados invalidos
            Quando eu digitar o usuario "<usuario>"
            E a senha "<senha>"
            Então deve exibir a mensagem de alerta "Usuário ou senha inválidos"

            Exemplos:
            | usuario             | senha    |
            | mirela@ebac.com     | Ebac@123 |
            | mirella@ebac.com.br | 123@XXX  |
            | mirella@ebac.com    | 123@XXX  |