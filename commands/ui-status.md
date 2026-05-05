# /ui:status

Check whether the choir UI is reachable and healthy.

## Usage

```
/ui:status
```

## Implementation

```bash
curl -sf http://localhost:3434/api/health && echo "choir-ui: UI is up" || echo "choir-ui: UI is not reachable at http://localhost:3434"
```
