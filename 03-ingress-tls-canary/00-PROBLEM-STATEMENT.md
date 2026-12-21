# Ingress, TLS, canary

## Problem statement

A raw LB IP over HTTP is not shippable; need a trusted hostname, self-renewing certificates, a weighted canary, and a rate limit that is a reviewable commit.
