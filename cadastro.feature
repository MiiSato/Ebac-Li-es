            #language: pt

            Funcionalidade: Tela de Cadastro
            Como cliente EBAC-SHOP
            Quero concluir meu Cadastro
            Para finalizar minha compra

            Contexto:
            Dado que eu acesse a pagina de Cadastro da EBAC-SHOP

            Cenario: Dados obrigatorios
            Quando eu preencha todos os campos obrigatorios com dados validos
            E clicar em "finalizar cadastro"
            Então o cadastro deve ser concluido com sucesso

            Esquema do Cenario: e-mail em formato inválido
            Quando eu preencher todos os campos obrigatorios com dados invalidos
            E alterar o campo e-mail para <email>
            E clicar em finalizar cadastro
            Então deve exibir a mensagem de erro "E-mail invalido"

            Exemplos:
            | email        |
            | mirella.com  |
            | @ebac.com    |
            | mirella@     |
            | mirella@ebac |

            Esquema do Cenario: Cadastro com campo obrigatorio vazios
            Quando eu preencher todos os campos obrigatorios com dados validos
            E deixar o espaço <campo> vazios
            E clicar em "finalizar cadastro"
            Então deve exibir a mensagem de alerta <Preencha os campos obrigatorios>

            Exemplos:
            | campos   |
            | Nome     |
            | país     |
            | endereço |
            | cidade   |
            | CEP      |
            | telefone |
            | e-mail   |

