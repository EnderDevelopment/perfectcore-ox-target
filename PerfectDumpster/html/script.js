const container = document.getElementById('container');
const lootList = document.getElementById('lootList');
const closeBtn = document.getElementById('closeBtn');

function closeUI() {
    container.classList.add('hidden');
    fetch(`https://${GetParentResourceName()}/close`, {
        method: 'POST',
        body: '{}'
    });
}

function openUI(loot) {
    lootList.innerHTML = '';
    loot.forEach((entry, index) => {
        const div = document.createElement('div');
        div.className = 'loot-item';
        div.style.animationDelay = (index * 0.08) + 's';

        const iconClass = entry.item.includes('lockpick') || entry.item.includes('screwdriver')
            ? 'fa-solid fa-screwdriver-wrench'
            : 'fa-solid fa-cube';

        div.innerHTML = `
            <div class="loot-icon"><i class="${iconClass}"></i></div>
            <div class="loot-name">${entry.label}</div>
            <div class="loot-amount">x${entry.amount}</div>
        `;
        lootList.appendChild(div);
    });
    container.classList.remove('hidden');
}

closeBtn.addEventListener('click', closeUI);

document.addEventListener('keydown', (e) => {
    if (e.key === 'Escape') closeUI();
});

window.addEventListener('message', (event) => {
    const data = event.data;
    if (data.action === 'open') {
        openUI(data.loot || []);
    }
});
