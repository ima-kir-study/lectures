.PHONY: ma
ma: ## build and watch mathematical analysis notes
	@nohup typst watch mathematical_analysis.typ > /dev/null 2>&1 &
	@nohup zathura mathematical_analysis.pdf > /dev/null 2>&1 &
	@nvim mathematical_analysis.typ
	echo -e "\033[32mOpening mathematical analysis lectures!"

.PHONY: la
la: ## build and watch linear algebra notes
	@nohup typst watch linear_algebra.typ > /dev/null 2>&1 &
	@nohup zathura linear_algebra.pdf > /dev/null 2>&1 &
	@nvim linear_algebra.typ
	echo -e "\033[32mOpening linear algebra lectures!"

.PHONY: help
help: ## show available make targets with short descriptions
	@cat $(MAKEFILE_LIST) | grep -e "^[a-zA-Z_\-]*: *.*## *" | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

