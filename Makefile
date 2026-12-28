deploy:
	$(eval VERSION := $(shell cat src/version))
	git tag v$(VERSION) -s -m ""
	git tag -f v7 -s -m ""
	git push --atomic origin refs/tags/v$(VERSION) +refs/tags/v7
