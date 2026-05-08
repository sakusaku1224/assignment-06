document.addEventListener("turbo:load", function () {
  const deleteModal = document.getElementById("deleteModal");
  if (!deleteModal) return;
  if (deleteModal.dataset.listenerAdded) return;
  deleteModal.dataset.listenerAdded = "true";

  deleteModal.addEventListener("show.bs.modal", function (event) {
    const button = event.relatedTarget;
    const url = button.getAttribute("data-delete-url");
    document.getElementById("deleteConfirmBtn").closest("form").action = url;
    const title = button.getAttribute("data-delete-title");
    document.getElementById("deleteModalTitle").textContent =
      `「${title}」の予定を削除しますか？`;
  });
});

document.addEventListener("turbo:before-cache", function () {
  document.querySelectorAll(".modal-backdrop").forEach((el) => el.remove());
  document.body.classList.remove("modal-open");
  document.body.style.removeProperty("overflow");
  document.body.style.removeProperty("padding-right");
});
