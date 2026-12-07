// A minimal, hand-written replacement for Rails' `jquery_ujs`/`rails-ujs`,
// which the Rails app relied on (via `//= require jquery_ujs`) to turn
// `data-method="delete" data-confirm="..."` anchors -- like the papers
// index's "Destroy" link -- into a real confirm-then-DELETE request. Pulling
// in the whole rails-ujs package for this one behavior would be more than
// what's actually used; this ports just the piece this app's templates need.
document.addEventListener("click", (event) => {
  const link = event.target.closest("a[data-method]");
  if (!link) return;

  event.preventDefault();

  if (link.dataset.confirm && !window.confirm(link.dataset.confirm)) return;

  const form = document.createElement("form");
  form.method = "post";
  form.action = link.href;
  form.hidden = true;

  const methodField = document.createElement("input");
  methodField.type = "hidden";
  methodField.name = "_method";
  methodField.value = link.dataset.method;
  form.append(methodField);

  const csrfMeta = document.querySelector('meta[name="csrf-token"]');
  if (csrfMeta) {
    const csrfField = document.createElement("input");
    csrfField.type = "hidden";
    csrfField.name = "_csrf_token";
    csrfField.value = csrfMeta.content;
    form.append(csrfField);
  }

  // Only the "Login" link (POST to /auth/entra_id) actually needs this --
  // it's harmless to attach to every other data-method link too, since
  // nothing else reads an `authenticity_token` param. Simpler than
  // conditionally checking the link's destination.
  const omniauthMeta = document.querySelector('meta[name="omniauth-authenticity-token"]');
  if (omniauthMeta) {
    const omniauthField = document.createElement("input");
    omniauthField.type = "hidden";
    omniauthField.name = "authenticity_token";
    omniauthField.value = omniauthMeta.content;
    form.append(omniauthField);
  }

  document.body.append(form);
  form.submit();
});
