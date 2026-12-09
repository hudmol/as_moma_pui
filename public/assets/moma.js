(function() {
  function setupBrowseDropdown() {
    const navbar = document.querySelector('#navigation .navbar-nav');

    // const homeMenuItem = document.createElement('li');
    // homeMenuItem.classList.add('nav-item', 'p-2');
    // const homeLink = document.createElement('a');
    // homeLink.classList.add('nav-link');
    // homeLink.href = '/';
    // const homeIcon = document.createElement('i');
    // homeIcon.classList.add('fa', 'fa-home');
    // homeIcon.setAttribute('aria-hidden', 'true');
    // homeLink.appendChild(homeIcon);
    // homeMenuItem.appendChild(homeLink);
    // navbar.insertBefore(homeMenuItem, navbar.firstChild);

    const browseMenuItem = navbar.querySelector(`li a[href="${APP_PATH}#"]`);

    const browseDropdown = document.createElement('ul');
    browseDropdown.classList.add('dropdown-menu');
    browseDropdown.classList.add('browse-dropdown-menu');

    const browseMenuItems = [
      { text: 'Collections', href: APP_PATH + 'repositories/resources' },
      { text: 'Subjects', href: APP_PATH + 'subjects' },
      { text: 'Names', href: APP_PATH + 'agents' }
    ];

    browseMenuItems.forEach(item => {
      const menuItem = document.createElement('li');
      const link = document.createElement('a');
      link.textContent = item.text;
      link.href = item.href;
      menuItem.appendChild(link);
      browseDropdown.appendChild(menuItem);
    });

    browseMenuItem.parentElement.classList.add('dropdown');
    browseMenuItem.setAttribute('data-toggle', 'dropdown');
    browseMenuItem.setAttribute('aria-haspopup', 'true');
    browseMenuItem.setAttribute('aria-expanded', 'false');
    browseMenuItem.setAttribute('href', 'javascript:void(0);');
    browseMenuItem.classList.add('browse-button');
    const chevronIcon = document.createElement('i');
    chevronIcon.classList.add('fa', 'fa-chevron-down');
    chevronIcon.setAttribute('aria-hidden', 'true');
    browseMenuItem.appendChild(chevronIcon);
    browseMenuItem.parentElement.appendChild(browseDropdown);

    browseMenuItem.addEventListener('click', function(event) {
      event.preventDefault();
      browseDropdown.classList.toggle('show');
    });

    document.addEventListener('click', function(event) {
      if (!browseMenuItem.parentElement.contains(event.target)) {
        browseDropdown.classList.remove('show');
      }
    });

    document.addEventListener('keyup', function(event) {
      if (browseMenuItem.parentElement.contains(event.target)) {
        if (event.key === 'Escape' || event.key === 'Esc') {
          event.preventDefault();
          browseDropdown.classList.remove('show');
          browseMenuItem.focus();
        }
      }
    });

    browseMenuItem.addEventListener('keydown', function(event) {
      if (event.key === 'ArrowDown') {
        event.preventDefault();
        browseDropdown.classList.add('show');
        browseDropdown.querySelector('a').focus();
      }
    });

    browseDropdown.addEventListener('keydown', function(event) {
      if (event.key === 'ArrowDown') {
        event.preventDefault();
        const nextItem = event.target.parentElement.nextElementSibling;
        if (nextItem) {
          nextItem.querySelector('a').focus();
        } else {
          browseDropdown.querySelector('a').focus();
        }
      } else if (event.key === 'ArrowUp') {
        event.preventDefault();
        const prevItem = event.target.parentElement.previousElementSibling;
        if (prevItem) {
          prevItem.querySelector('a').focus();
        } else {
          browseDropdown.querySelector('li:last-child a').focus();
        }
      }
    });
  }

  function setupNavSearch() {
    const navbar = document.querySelector('#navigation .navbar-nav');

    const searchForm = document.createElement('form');
    searchForm.classList.add('navbar-form');
    searchForm.classList.add('navbar-search-form');
    searchForm.setAttribute('action', APP_PATH + 'search');
    searchForm.setAttribute('method', 'get');

    const searchInput = document.createElement('input');
    searchInput.classList.add('form-control');
    searchInput.setAttribute('type', 'text');
    searchInput.setAttribute('name', 'q[]');
    searchForm.appendChild(searchInput);

    [
      {name: 'op[]', value: ''},
      {name: 'limit', value: ''},
      {name: 'field[]', value: ''},
      {name: 'from_year[]', value: ''},
      {name: 'to_year[]', value: ''},
      {name: 'search', value: 'commit'},
    ].forEach(hiddenField => {
      const input = document.createElement('input');
      input.setAttribute('type', 'hidden');
      input.setAttribute('name', hiddenField.name);
      input.setAttribute('value', hiddenField.value);
      searchForm.appendChild(input);
    });

    const searchButton  = document.createElement('button');
    searchButton.classList.add('btn', 'btn-default');
    searchButton.setAttribute('type', 'submit');
    const searchIcon = document.createElement('i');
    searchIcon.classList.add('fa', 'fa-search');
    searchIcon.setAttribute('aria-hidden', 'true');
    searchButton.appendChild(searchIcon);

    searchForm.appendChild(searchButton);

    const navItem = document.createElement('li');
    navItem.classList.add("nav-item", "nav-search-form");
    navItem.appendChild(searchForm);
    navbar.appendChild(navItem);

    const mobileSearch = document.createElement('div');
    mobileSearch.classList.add('mobile-search');
    mobileSearch.appendChild(searchForm.cloneNode(true));
    document.querySelector('#navigation').after(mobileSearch);
  }

  function repositionBreadcrumb() {
    const main = document.querySelector('main#content');
    const breadcrumbs = document.querySelector('ul.breadcrumb');

    if (breadcrumbs) {
      const parent = breadcrumbs.parentElement;
      main.prepend(parent);
    }
  }

  function repositionRecordInfo() {
    const recordInfo = document.querySelector('#info_row');
    const findingAidMain = document.querySelector('main.finding-aid');

    if (recordInfo && findingAidMain) {
      findingAidMain.prepend(recordInfo);

      const actions = document.querySelector('.page_actions');

      if (actions) {
        recordInfo.querySelector('h1').parentElement.append(actions);
      }
    }
  }

  document.addEventListener('DOMContentLoaded', setupBrowseDropdown);
  // if (!window.location.pathname.endsWith('/search')) {
  document.addEventListener('DOMContentLoaded', setupNavSearch);
  // }
  document.addEventListener('DOMContentLoaded', repositionBreadcrumb);
  document.addEventListener('DOMContentLoaded', repositionRecordInfo);
})();