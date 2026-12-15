// This app's stand-in for the bits of rails-ujs/jquery_ujs that dealt with
// CSRF tokens - imported once from app.js. Handles two *different*,
// differently-formatted tokens, because this port layers OmniAuth (which
// has its own CSRF/authenticity-token check) on top of Hanami (which has
// its own, separate CSRF protection):
//
// - OmniAuth::AuthenticityTokenProtection, satisfied via the
//   `authenticity_token` param, read from
//   `<meta name="omniauth-csrf-token">` (rendered by
//   RepecwpHanami::Views::Helpers#omniauth_authenticity_token - see that
//   method's comment on why it can't just reuse Hanami's own token below).
// - Hanami::Action::CSRFProtection, satisfied via the `_csrf_token` param
//   (or whatever `<meta name="csrf-param">` names), read from
//   `<meta name="csrf-token">` (both rendered by the layout's
//   `csrf_meta_tags` call - see app/templates/layouts/app.html.erb's
//   comment on its own `.html_safe`/`&.` gotchas).

// Ported from Sprockets' `//= require jquery_ujs`. The "Login" link
// (app/templates/pul_assets/_menu.html.erb) is rendered by lux-menu-bar as
// a plain `<a href="/auth/entra_id" data-method="post">` - OmniAuth's
// request phase only accepts POST (CVE-2015-9284), so a bare click would
// otherwise just GET the link and get rejected. This is the one bit of
// jquery_ujs' behavior the app actually needs (no other `data-method` links
// exist), so it's a small handler rather than a full ujs library. A
// document-level listener, not one bound to the link at mount time, since
// lux-menu-bar (Vue) renders/re-renders the menu after this script runs.
document.addEventListener("click", (event) => {
  const link = event.target.closest("a[data-method]");
  if (!link) return;

  event.preventDefault();

  const form = document.createElement("form");
  form.method = link.dataset.method;
  form.action = link.href;
  form.hidden = true;

  const csrfToken = document.querySelector('meta[name="omniauth-csrf-token"]')?.content;
  if (csrfToken) {
    const tokenInput = document.createElement("input");
    tokenInput.type = "hidden";
    tokenInput.name = "authenticity_token";
    tokenInput.value = csrfToken;
    form.appendChild(tokenInput);
  }

  document.body.appendChild(form);
  form.submit();
});

