let newX = 0, newY = 0, startX = 0, startY = 0;
let activeCard = null;
let isDragging = false;

document.querySelectorAll('.card-adult').forEach(card => {
    card.addEventListener('mousedown', mouseDown);
    card.addEventListener('click', flipCard);
});

function mouseDown(e) {
    activeCard = e.target.closest('.card-adult');
    if (!activeCard) return;

    startX = e.clientX;
    startY = e.clientY;
    isDragging = false;

    document.addEventListener('mousemove', mouseMove);
    document.addEventListener('mouseup', mouseUp);
}

function mouseMove(e) {
    if (!activeCard) return;

    let deltaX = e.clientX - startX;
    let deltaY = e.clientY - startY;

    if (!isDragging && (Math.abs(deltaX) > 5 || Math.abs(deltaY) > 5)) {
        isDragging = true;
    }

    if (isDragging) {
        activeCard.style.top = (activeCard.offsetTop + deltaY) + 'px';
        activeCard.style.left = (activeCard.offsetLeft + deltaX) + 'px';
        startX = e.clientX;
        startY = e.clientY;
    }
}

function mouseUp(e) {
    document.removeEventListener('mousemove', mouseMove);
    document.removeEventListener('mouseup', mouseUp);
    activeCard = null;
}

function flipCard(e) {
    if (isDragging) {
        e.stopPropagation();
        return;
    }

    const cardInner = e.currentTarget.querySelector('.card-inner');
    if (cardInner.style.transform === "rotateY(180deg)") {
        cardInner.style.transform = "rotateY(0deg)";
    } else {
        cardInner.style.transform = "rotateY(180deg)";
    }
}
