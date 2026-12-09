HOMEFILES := $(shell ls -A $(HOME))
DOTDIRS  := .claude .config
DOTFILES := $(filter-out $(DOTDIRS),$(shell ls -A dotfiles)) $(shell cd dotfiles && find $(DOTDIRS) -type f)
USER := $(shell whoami)

# Am I Windows?
ifeq ($(OS),Windows_NT)
  HOME := $(shell echo $$HOME)
endif


## ---------------------------------------------------------------
## Automated symlinks; recurses through every object in the
## dotfiles directory and creates links in the user's home dir
## for each. If a given file already exists in home, prompt for
## user input (overwrite/rename/cancel).
## ---------------------------------------------------------------
link: $(DOTFILES)

$(DOTFILES):
	$(eval DOT=$(PWD)/dotfiles/$@)
	$(eval HOMEDOT=$(HOME)/$@)
	@mkdir -p $(dir $(HOMEDOT))
	@if [ -d $(HOMEDOT) ]; then \
		rm -r $(HOMEDOT); \
	fi;
	@ln -sfn $(DOT) $(HOMEDOT)
	@echo " - Success - linked $(HOMEDOT) to $(DOT)"


## ---------------------------------------------------------------
## Environment variables; initialized in a ~/.env file
## ---------------------------------------------------------------
DOTENV := ~/.env
GITDIR := $(shell dirname $$PWD)

env: gitdir

gitdir:
	@echo -n "Setting GITDIR=$(GITDIR) in $(DOTENV). [Y/n]" && read ans && [ $${ans:-Y} = Y ]
	$(shell echo "GITDIR=$(GITDIR)" >> $(DOTENV))
