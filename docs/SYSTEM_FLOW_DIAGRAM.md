# System Architecture Flow
```
┌─────────────────┐
│   User/Client   │
└────────┬────────┘
         │
    ┌────┴──────────────────────────┐
    │                               │
┌───▼──────────┐         ┌──────────▼──────┐
│ Cloud Storage│         │  Cloud Server   │
│  (Website)   │         │  (Linux VM)     │
└───┬──────────┘         └──────────┬──────┘
    │                               │
    │         ┌───────────────┐     │
    │         │   Backup      │     │
    │         │   Location    │     │
    │         └───────────────┘     │
    └─────────────┬───────────────┬─┘
                  │               │
          ┌───────▼────────┬──────▼────────┐
          │   Monitoring   │   Logging     │
          └────────────────┴───────────────┘
```

## Components:
1. **Cloud Storage**: Hosts static website files
2. **Cloud Server**: Runs application with auto-start services
3. **Backup Location**: Secondary storage for recovery
4. **Monitoring**: Tracks system health and resource usage
5. **Logging**: Records all activities and failures
