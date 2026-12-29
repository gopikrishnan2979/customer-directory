# Architecture

Clean Architecture in three layers, grouped by feature.

```
presentation  →  domain  ←  data
widgets, blocs   entities,   Dio, JSON,
                 use cases,  local cache
                 repository
                 interface
```

Arrows show who may import whom. The domain imports neither of the others, so business rules can be
tested without Flutter, HTTP or storage.

## Where things are

```
lib/
  main.dart             creates the real API client and cache
  app/                  providers, routes, and the screens put together
  core/                 failures, Result, theme, shared widgets
  features/
    customers/
      domain/           entities, repository interface, use cases
      data/             DTOs, remote and local sources, repository
      presentation/     list/ (bloc) and detail/ (cubit)
    insights/           counts and charts
    settings/           light and dark theme
test/                   same layout as lib/
```

`insights` uses the customers domain, but the customers feature doesn't know that `insights` exists.
`app/customers_pane.dart` puts the insights card into the list. To remove Insights, delete its
folder and its few references in `app/`.

## Follow one request

Typing "emily johnson":

1. `CustomerSearchField` sends `queryChanged` to `CustomerListBloc` on each keystroke.
2. The bloc waits 400 ms. Another keystroke cancels the wait (`restartable()`).
3. `SearchCustomers` asks the repository for "emily", then keeps names containing "emily johnson".
4. `CustomerRepositoryImpl` calls `CustomerRemoteSource`, maps DTOs to `Customer`, and turns any
   exception into a `Failure`.
5. The bloc emits a new `CustomerListState`, and `CustomerListView` redraws.

## Main decisions

### Use cases only where there is logic

`SearchCustomers`, `FilterCustomers` and `GetCustomerInsights` hold real rules. Loading a page or a
customer has none, so the bloc calls the repository directly. A use case there would only forward
the call.

### One state class for the list, sealed states elsewhere

The list stays on screen during a refresh, a search, a failed next page and while offline. Those
overlap, so `CustomerListState` is one class with a few status fields. Details and Insights are only
ever loading, loaded or failed, so theirs are sealed unions.

### Old replies never overwrite new ones

`restartable()` only cancels events of the same type. A slow *next page* could still land after a
*search* has replaced the list. The bloc therefore numbers each load (`_currentLoad`) and drops a
reply whose number is out of date. In the two-pane layout each customer gets their own
`CustomerDetailCubit`, which is closed when another customer is picked.

### Errors are values

Repositories return `Result<T>`: a `Success` or a `Failed` with a `Failure`. Both are sealed, so
forgetting the error case doesn't compile. Dio's exceptions stop at the data layer.

There is no connectivity check before a request. Being on Wi-Fi doesn't mean the internet works, so
the app tries the request and reports what happened.

### Offline

Each loaded page is added to a saved list, and reloading the first page starts it over. When loading
fails because of the connection, the app shows that list with a banner. A server error is shown as
an error instead, because hiding it behind old data would be misleading.

### The URL decides what is open, the width decides the layout

| URL | Phone | 840 px and wider |
|---|---|---|
| `/` | List | List and insights |
| `/customers/:id` | Details | List and details |
| `/insights` | Insights | List and insights |

Links and the browser's back button work without extra code. A page opened from a link has no card to
take the name from, so the detail request also asks for the name, photo and email.

## Tests

| What | How |
|---|---|
| Repository | Real Dio, JSON parsing and cache, with a fake server behind them |
| Use cases and insights | Plain unit tests |
| `CustomerListBloc` | Debounce, paging, retry, offline, and replies that arrive late |
| Whole app | Widget tests with a mock repository: list, search, details, insights, theme, two panes, and small screens with large text |

`CustomerDirectoryApp` takes its repository as a parameter, so a widget test can run the whole app
without a network.
