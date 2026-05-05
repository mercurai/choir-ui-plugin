# /ui:open

Open the choir observability UI in a browser.

## Usage

```
/ui:open
```

## Implementation

```bash
xdg-open http://localhost:3434 2>/dev/null || open http://localhost:3434 2>/dev/null || echo "choir-ui: open http://localhost:3434 in your browser"
```
