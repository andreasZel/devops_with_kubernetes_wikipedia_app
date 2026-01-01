# Wikipedia App - Kubernetes Deployment

A Kubernetes application that serves Wikipedia pages using k3d for the [devops with kubernetes class of MOOC.fi](https://courses.mooc.fi/org/uh-cs/courses/devops-with-kubernetes).

To deploy:

1. **Build and push the images to dockerhub**, and change the `./manifest/deployment.yaml` **image names**.

2. Create a k3d cluster with

```bash
k3d cluster create --port "30080:30080@loadbalancer" --agents 1
```

3. Apply resources with

```bash
cd manifest
kubectl apply -k .
```

Then we can access `http://localhost:30080/`