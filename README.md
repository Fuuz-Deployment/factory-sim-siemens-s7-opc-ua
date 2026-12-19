# Factory Sim Siemens S7 (OPC UA)

**Part 1 of 2: the simulator.** Part 2 is its Fuuz package, [Factory Sim Siemens S7 (OPC UA) Package](https://marketplace.fuuz.com/apps/factory-pkg-siemens-s7-opc-ua) ([repo](https://github.com/Fuuz-Deployment/factory-pkg-siemens-s7-opc-ua)).

Siemens S7-1500, S7-1200 and S7-300 CPUs on S7comm, with the CPU's OPC UA server.

This is the **Siemens S7 PLCs (S7comm + OPC UA)** simulator (`s7-siemens`) of the [Factory Simulation Suite](https://github.com/Fuuz-Deployment/factory-simulation-suite). It runs on
your own computer in the fuuz-sim app, speaks its native protocol on ports 7041, 102, 4941, and has its own web page at http://localhost:7041
to watch it run and inject faults. Nothing is installed into Fuuz from here: that is Part 2.

## How the two parts fit

| | What it is | Where it runs | Marketplace listing |
|---|---|---|---|
| Part 1 | This simulator | Your computer, in the fuuz-sim app | [Factory Sim Siemens S7 (OPC UA)](https://marketplace.fuuz.com/apps/factory-sim-siemens-s7-opc-ua) |
| Part 2 | Its Fuuz package: 1 device, 24 device subscriptions, 3 data flows and 1 screen | Your Fuuz tenant | [Factory Sim Siemens S7 (OPC UA) Package](https://marketplace.fuuz.com/apps/factory-pkg-siemens-s7-opc-ua) |
| Suite | The fuuz-sim app (installer, setup wizard, dashboard) and the shared device gateway (`sims-gateway`, in Docker) | Your computer | [Factory Simulation Suite](https://marketplace.fuuz.com/apps/factory-simulation-suite) |

The fuuz-sim app installs only the version Fuuz approved on this simulator's listing: the release has to come from
the approved commit.

## Install the simulator

The fuuz-sim installer (Factory Simulation Suite) for Windows, macOS and Linux runs this simulator: pick
**Siemens S7 PLCs (S7comm + OPC UA)** in the setup wizard and turn it on in the dashboard. The installer is not
released yet. It runs a CPU 1516-3 PN/DP: its page is http://localhost:7041, S7comm on port 102 and OPC UA on
`opc.tcp://localhost:4941`. The Fuuz device gateway (`sims-gateway`) runs in Docker and reaches it on the host at
`opc.tcp://host.docker.internal:4941`.

### Run from source (for developers)

Node.js 22 or later:

```
npm ci
PRESET=siemens-1516-3pn UI_PORT=7041 OPCUA_PORT=4941 npm start    # S7comm on 102 (PROTOCOL_PORT)
PRESET=siemens-1215c UI_PORT=7042 PROTOCOL_PORT=10242 OPCUA_PORT=4942 npm start
npm test
```

Without those variables it starts the 1516 with its UI on 8080, S7comm on 102 and OPC UA on 4840. On Linux, port
102 needs extra rights: set `PROTOCOL_PORT` to a port above 1024. [SIMULATOR.md](SIMULATOR.md) has the presets and
variables.

## Connect it to Fuuz (Part 2)

1. Pair the gateway once: open http://localhost:5990, sign in with your Fuuz email, password and domain, pick your
   tenant, keep the suggested gateway user email and click **Create/Log in user**. It pairs as `sims-gateway`.
2. Install [Factory Sim Siemens S7 (OPC UA) Package](https://marketplace.fuuz.com/apps/factory-pkg-siemens-s7-opc-ua) into the same tenant from the Fuuz Marketplace.
3. Give yourself the **Plant Simulators** role, then open **Siemens S7 Dashboard**. The simulator's own page walks through
   the same steps under **Connect to Fuuz**.

For development, demos and training, not for production use.

## The simulator's source

This repo holds the simulator's source and tests. See [SIMULATOR.md](SIMULATOR.md) for the device, its protocol
and how to run it. A `vX.Y.Z` tag (matching `package.json`) runs the tests and publishes the release that the
fuuz-sim app installs once Fuuz approves the version on the marketplace. It is built on the
[Factory Simulation Suite SDK](https://github.com/Fuuz-Deployment/factory-sim-sdk).
