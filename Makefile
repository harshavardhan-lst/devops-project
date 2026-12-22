DOCKER_ID = harshavdoc
IMAGE_NAME = devops-app
VERSION ?= v1

.PHONY: build test push run

build:
	docker build -t $(IMAGE_NAME) .

test:
	docker run --rm $(IMAGE_NAME) python -m pytest -q

push:
	docker tag $(IMAGE_NAME) $(DOCKER_ID)/$(IMAGE_NAME):$(VERSION)
	docker push $(DOCKER_ID)/$(IMAGE_NAME):$(VERSION)

run:
	docker run --rm -p 5002:5000 $(IMAGE_NAME)