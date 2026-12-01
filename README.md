### Projeto Integrador: Aplicativo Mobile Tuaregue Automotiva

Aplicativo móvel desenvolvido em Flutter para o sistema de agendamento interno da oficina mecânica Tuaregue Automotiva. O aplicativo permite o gerenciamento completo da agenda de serviços, atribuição de colaboradores, controle de serviços oferecidos, fluxo de convites entre mecânicos e emissão de comprovantes de agendamento em PDF de maneira 100% digital.

Repositório da API: https://github.com/PI-TUAREGUE/Back-End

Tecnologias

    Framework: Flutter

    Linguagem: Dart

    Arquitetura de Interface: MVVM (Model-View-ViewModel)

    Comunicação HTTP: Dio

    Persistência Local: SharedPreferences (Armazenamento de Token JWT e Sessão)

    Tipografia: Google Fonts

    Geração e Envio de Documentos: Share Plus & Path Provider (Emissão de PDF)

    Upload de Mídia: Image Picker (Captura via Câmera e Galeria)

## Arquitetura

O projeto foi desenvolvido utilizando a arquitetura MVVM (Model-View-ViewModel), visando a separação de responsabilidades e facilitando a escalabilidade e manutenção da interface.

    Views: Telas e componentes visuais da aplicação (Agenda, Serviços, Colaboradores, Detalhes e Perfil).

    ViewModels: Gerenciadores de estado responsáveis pela lógica de apresentação entre as telas e os dados.

    Models: Representação das entidades de domínio do sistema (Agendamentos, Serviços, Funcionários e Convites).

    Repositories & Services: Camada responsável pela comunicação com os endpoints da API REST e integração com recursos nativos do dispositivo.

## Como Executar

O projeto é executado diretamente no ambiente Flutter, em dispositivo físico Android ou emulador. Antes de iniciar, suba o Back-End seguindo as instruções do repositório da API.

    Clone o repositório:
    Bash

    git clone https://github.com/PI-TUAREGUE/Front-End.git

    Instale as dependências:
    Bash

    flutter pub get

    Configure a conexão com a API:
    O arquivo lib/data/network/requester.dart define a URL base do servidor (padrão: http://localhost:3000).

    Com o celular ou emulador conectado, redirecione a porta:
    Bash

    adb reverse tcp:3000 tcp:3000

    Execute o aplicativo:
    Bash

    flutter run

Também é possível executar pelo Android Studio abrindo a pasta Front-End e clicando em Run (Shift + F10).

## Usuário de teste

Utilize as credenciais geradas pelo seed do Back-End (`npm run seed:test-user`):

- E-mail: `teste@tuaregue.com`
- Senha: `Teste123!`
- Cargos: Administrador e Mecânico

Ao realizar o login, o token JWT é armazenado localmente e a sessão é mantida entre as aberturas do aplicativo. Não use essas credenciais em produção.

Segurança e Roles

O acesso é controlado por permissões granulares baseadas no cargo do colaborador logado:

    Employee: Colaboradores que usufruem do aplicativo.

    Cargos:  Mecânico: Visualiza a agenda, realiza agendamentos, edita status, convida outros mecânicos e emite comprovantes em PDF.
             Administrador: Possui as permissões de mecânico e acesso exclusivo para cadastrar e editar Serviços e Funcionários.
