# Flutter Clean Architecture Template

Template base para projetos Flutter com Clean Architecture, DDD e organização Feature-based. Inclui 3 telas de exemplo funcionais (Auth, Home, Profile) para demonstrar a arquitetura na prática.

---

## Stack

| Responsabilidade | Pacote |
|---|---|
| Estado | `flutter_bloc` + `bloc` |
| Injeção de dependências | `get_it` |
| Navegação | `go_router` |
| HTTP | `http` |
| Armazenamento seguro | `flutter_secure_storage` |
| Erros funcionais | `dartz` (Either) |
| i18n | `flutter_localizations` + `intl` |
| Comparação de objetos | `equatable` |

**Dev:** `bloc_test`, `mocktail`, `flutter_lints`

---

## Estrutura de Pastas

```
lib/
├── core/
│   ├── di/          # service_locator.dart (get_it)
│   ├── error/       # failures.dart, exceptions.dart
│   ├── network/     # http_client.dart, api_endpoints.dart
│   ├── storage/     # secure_storage_service.dart
│   ├── theme/       # app_theme.dart, theme_cubit.dart
│   ├── l10n/        # app_pt.arb, app_en.arb
│   ├── router/      # app_router.dart (go_router + auth guard)
│   └── utils/       # constants, extensions, typedefs
│
├── features/
│   ├── auth/
│   │   ├── domain/
│   │   │   ├── entities/      # user_entity.dart
│   │   │   ├── repositories/  # auth_repository.dart (contrato)
│   │   │   └── usecases/      # login_usecase.dart, logout_usecase.dart
│   │   ├── data/
│   │   │   ├── models/        # user_model.dart
│   │   │   ├── datasources/   # auth_remote_datasource.dart
│   │   │   └── repositories/  # auth_repository_impl.dart
│   │   └── presentation/
│   │       ├── bloc/          # auth_bloc.dart, auth_event.dart, auth_state.dart
│   │       ├── pages/         # login_page.dart
│   │       └── widgets/       # login_form.dart
│   │
│   ├── home/
│   │   └── presentation/
│   │       ├── bloc/          # home_cubit.dart
│   │       └── pages/         # home_page.dart
│   │
│   └── profile/
│       ├── domain/
│       │   ├── repositories/  # profile_repository.dart
│       │   └── usecases/      # get_profile_usecase.dart
│       ├── data/
│       │   ├── models/        # profile_model.dart
│       │   ├── datasources/   # profile_remote_datasource.dart
│       │   └── repositories/  # profile_repository_impl.dart
│       └── presentation/
│           ├── bloc/          # profile_bloc.dart, profile_event.dart, profile_state.dart
│           ├── pages/         # profile_page.dart
│           └── widgets/       # profile_avatar.dart, theme_toggle.dart
│
└── main.dart

test/
├── core/
│   └── network/http_client_test.dart
└── features/
    └── auth/
        ├── domain/usecases/login_usecase_test.dart
        ├── data/repositories/auth_repository_impl_test.dart
        └── presentation/bloc/auth_bloc_test.dart
```

---

## Fluxo de Dados

```
UI (Page)
  └── BLoC/Cubit
        └── UseCase          ← domain puro, sem Flutter
              └── Repository (contrato)
                    └── Repository Impl
                          ├── RemoteDataSource  ← http
                          └── SecureStorage     ← flutter_secure_storage
```

**Regras de dependência:**
- `domain/` não depende de nada externo — Dart puro
- `data/` implementa contratos do `domain/`
- `presentation/` só acessa UseCases via BLoC
- `core/` é transversal, mas não depende de features

---

## Autenticação

**Fluxo de login:**
1. `LoginPage` dispara `LoginEvent` no `AuthBloc`
2. `AuthBloc` chama `LoginUseCase(email, password)`
3. `LoginUseCase` chama `AuthRepository.login()`
4. `AuthRepositoryImpl` chama `AuthRemoteDataSource.login()` via `http`
5. Token salvo no `SecureStorageService`
6. `AuthBloc` emite `AuthAuthenticated` → `go_router` redireciona para Home

**Auth guard:**
- App inicializa verificando token no `SecureStorage`
- Token presente → Home; ausente → Login
- Resposta 401 → logout automático + redirect para Login

---

## Tema

- `ThemeCubit` gerencia `ThemeMode` (light/dark)
- Toggle acessível na `ProfilePage`
- Estado do tema persistido no `SecureStorage`

---

## Internacionalização

- PT-BR como locale padrão, EN como alternativo
- Geração via `flutter gen-l10n`
- Acesso via `context.l10n` (extension)
- Fallback automático para PT-BR

---

## Tratamento de Erros

**Failures (domain):** `ServerFailure`, `AuthFailure`, `NetworkFailure`, `CacheFailure`

**Exceptions (data):** `ServerException`, `UnauthorizedException`, `NetworkException`

UseCases retornam `Either<Failure, T>` — BLoC mapeia para estados de erro tipados.

---

## Testes

- `login_usecase_test.dart` — sucesso, `AuthFailure`, `ServerFailure`
- `auth_repository_impl_test.dart` — mapeamento de exceções para Failures
- `auth_bloc_test.dart` — `LoginEvent` com sucesso e erro via `bloc_test`

---

## Como usar como template

1. Clone o repositório
2. Renomeie o pacote em `pubspec.yaml` e nos imports
3. Substitua `api_endpoints.dart` com sua base URL
4. Adicione suas features seguindo o padrão de `auth/`
