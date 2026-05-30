Root module
│
├── module network
│ └── возвращает subnet_id
│
└── module vm
└── использует subnet_id

Связь: subnet_id = module.network.subnet_id

## ID подсетки

`yc vpc subnet list --folder-id b1g4ok5u6n7f4cuijag5`

Получить публичный IP
`yc compute instance get chapter5-lesson2-std-ext-028-23 --format json | jq '.network_interfaces[0].nat_ip_address'`
