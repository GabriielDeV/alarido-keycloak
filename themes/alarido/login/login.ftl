<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Alarido — Entrar na sua conta</title>

    <link rel="stylesheet" href="${url.resourcesPath}/css/login.css">
</head>

<body>
<main class="alarido-login-page">

    <section class="alarido-brand-panel">
        <div class="alarido-brand-overlay"></div>

        <div class="alarido-brand-content">
            <div class="alarido-logo-glow">
                <img
                    src="${url.resourcesPath}/img/logo.png"
                    alt="Alarido Logo"
                    class="alarido-logo"
                >
            </div>

            <h1>Alarido</h1>
            <p>Leitura bíblica e mensagens espirituais em um só lugar</p>
        </div>
    </section>

    <section class="alarido-form-panel">
        <div class="alarido-mobile-brand">
            <img
                src="${url.resourcesPath}/img/logo.png"
                alt="Alarido Logo"
                class="alarido-mobile-logo"
            >
            <h2>Alarido</h2>
        </div>

        <div class="alarido-login-card">
            <header class="alarido-card-header">
                <h2>Entrar na sua conta</h2>
                <p>Bem-vindo de volta à sua jornada.</p>
            </header>

            <#if message?has_content>
                <div class="alarido-alert alarido-alert-${message.type}">
                    ${kcSanitize(message.summary)?no_esc}
                </div>
            </#if>

            <form id="kc-form-login" action="${url.loginAction}" method="post">

                <#if !usernameHidden??>
                    <div class="alarido-field">
                        <label for="username">
                            <#if !realm.loginWithEmailAllowed>
                                Nome de usuário
                            <#elseif !realm.registrationEmailAsUsername>
                                Nome de usuário ou e-mail
                            <#else>
                                E-mail
                            </#if>
                        </label>

                        <div class="alarido-input-wrapper">
                            <span class="alarido-input-icon">👤</span>
                            <input
                                id="username"
                                name="username"
                                type="text"
                                value="${(login.username!'')}"
                                autofocus
                                autocomplete="username"
                                placeholder="Digite seu e-mail ou usuário"
                                <#if usernameEditDisabled??>disabled</#if>
                            >
                        </div>
                    </div>
                </#if>

                <div class="alarido-field">
                    <div class="alarido-label-row">
                        <label for="password">Senha</label>

                        <#if realm.resetPasswordAllowed>
                            <a href="${url.loginResetCredentialsUrl}" class="alarido-forgot-link">
                                Esqueci minha senha
                            </a>
                        </#if>
                    </div>

                    <div class="alarido-input-wrapper">
                        <span class="alarido-input-icon">🔒</span>
                        <input
                            id="password"
                            name="password"
                            type="password"
                            autocomplete="current-password"
                            placeholder="Digite sua senha"
                        >
                    </div>
                </div>

                <#if realm.rememberMe && !usernameEditDisabled??>
                    <div class="alarido-remember">
                        <input
                            id="rememberMe"
                            name="rememberMe"
                            type="checkbox"
                            <#if login.rememberMe??>checked</#if>
                        >
                        <label for="rememberMe">Lembrar de mim</label>
                    </div>
                </#if>

                <#if auth.selectedCredential?has_content>
                    <input type="hidden" name="credentialId" value="${auth.selectedCredential}">
                </#if>

                <button type="submit" id="kc-login" class="alarido-submit">
                    Entrar
                </button>
            </form>

            <#if social.providers?? && social.providers?size gt 0>
                <div class="alarido-divider">
                    <span>ou continue com</span>
                </div>

                <div class="alarido-social-list">
                    <#list social.providers as p>
                        <a
                            id="social-${p.alias}"
                            class="alarido-social-button"
                            href="${p.loginUrl}"
                        >
                            <span class="alarido-social-icon">
                                <#if p.alias == "google">G<#else>${p.displayName[0]}</#if>
                            </span>
                            Entrar com ${p.displayName}
                        </a>
                    </#list>
                </div>
            </#if>

            <#if realm.registrationAllowed>
                <div class="alarido-register">
                    <p>
                        Não tem uma conta?
                        <a href="${url.registrationUrl}">Criar conta</a>
                    </p>
                </div>
            </#if>
        </div>

        <footer class="alarido-footer">
            © Alarido — <span>Plataforma de leitura espiritual</span>
        </footer>
    </section>

</main>
</body>
</html>