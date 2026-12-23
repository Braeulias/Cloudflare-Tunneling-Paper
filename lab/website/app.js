const button = document.querySelector("button");
button.onclick = () => {
  const dark = document.body.classList.toggle("dusk");
  button.textContent = dark ? "Switch to dawn" : "Switch to dusk";
};
