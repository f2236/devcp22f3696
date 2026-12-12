# Dockerized Java Build Configuration

A Maven and multi-stage Docker build configuration for a Java 11 calculator application.

The Dockerfile defines a Maven build stage and a Temurin runtime stage. The current main branch contains the Dockerfile and Maven configuration but lacks the referenced `src/` directory. A complete application checkout is required before building.
