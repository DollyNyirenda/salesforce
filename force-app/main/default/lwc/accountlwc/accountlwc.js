import { LightningElement } from 'lwc';
import searchAccount from '@salesforce/apex/AccountLWCCtrl.search';
import saveAccount from '@salesforce/apex/AccountLWCCtrl.save';
import deleteAccount from '@salesforce/apex/AccountLWCCtrl.deleteRecord';


export default class accountlwc extends LightningElement {
    
    listAccount = [];
    editObject = {};
    selectedIndex = -1;

    showEditModal = false;
    showDelModal = false;

    isLoading = false;

    // onClick method button Search
    search(event){
        this.isLoading = true;
        var condition = this.template.querySelector('[data-search="condition"]').value;
        searchAccount({condition: condition})
        .then(result => {
            if (result){
                this.listAccount = result;
            }
            this.isLoading = false;
        })
    }
    
    // onClick method button New
    newAccount(event){
        this.showEditModal = true;
        this.editObject.Id = null;
        this.editObject.Name = '';
        this.editObject.Phone = '';
    }

    // onClick method icon Edit inline
    clickEditIcon(event){
        this.showEditModal = true;
        this.selectedIndex = event.target.dataset.index;
        this.editObject.Id = this.listAccount[this.selectedIndex].Id;
        this.editObject.Name = this.listAccount[this.selectedIndex].Name;
        this.editObject.Phone = this.listAccount[this.selectedIndex].Phone;
    }

    // onClick method icon Delete inline
    clickDelIcon(event){
        this.selectedIndex = event.target.dataset.index;
        this.showDelModal = true;
    }

    // onClick Save button on popup modal
    handleSave(event){

        this.showEditModal = false;
        this.isLoading = true;

        this.editObject.Name = this.template.querySelector('[data-edit="name"]').value;
        this.editObject.Phone = this.template.querySelector('[data-edit="phone"]').value;
        
        saveAccount({objectAccount: this.editObject})
        .then(result => {
            this.search(null);
        })
    }

        // onClick Delete button on popup modal
    handleDelete(event){

        this.showDelModal = false;
        this.isLoading = true;

        var delAcc = this.listAccount[this.selectedIndex];
        
        deleteAccount({objectAccount: delAcc})
        .then(() => {
            this.search(null);
        })
    }

    // onClick Cancel button on popup modal
    handleCancel(event){
        this.showEditModal = false;
        this.showDelModal = false;
    }

}