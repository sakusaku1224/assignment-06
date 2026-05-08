document.addEventListener("DOMContentLoaded", function () {
  const deleteModal = document.getElementById("deleteModal");
  deleteModal.addEventListener("show.bs.modal", function (event) {
    const button = event.relatedTarget;
    const url = button.getAttribute("data-delete-url");
    document.getElementById("deleteConfirmBtn").closest("form").action = url;
    const title = button.getAttribute("data-delete-title");
    document.getElementById("deleteModalTitle").textContent =
      `「${title}」の予定を削除しますか？`;
  });
});
