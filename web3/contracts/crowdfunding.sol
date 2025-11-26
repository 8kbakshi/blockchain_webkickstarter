// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.9;

contract crowdfunding {
   
    struct campaign{
        address owner;
        string title;
        string description;
        uint256 deadline;
        unint256 amountCollected;
        string image;
        address[] donators;
        unint256[] donations;
    }
    mapping(unit256 => campaign) public campaigns;
    unint256 public numberOfcampaigns = 0;
     funtion createcampaigns(address_owner,string memory_title,string memory_description,uint256_target,unint256_deadline,string memory_image) 
     public return(uint256){
        campaigns storage campaign = campaigs[numberOfcampaigns];
        //is everything okay?
        require(campaign.deadline < block.timestamp,"the deadline should be date in the future.");
        campaign.owner = _owner;
        campaign.title=_title;
        campaign.target = _target;
        campaign.deadline = _deadline;
        campaign.amountCollected = 0;
        campaign.image = _image;
        numberof campaigns++;
         

        return numberOfcampaigns -1;
     }
     funtion donateTocampaign(unint256_id) public payable{
        unint256 amount = msg.value;
        campaign stoarge = campaigns[_id];
        campaign.donations.push(msg.sender);
        campaign.donation.push(amount);
        (bool sent,) = payable(campaign.owner).call{value: amount}("");
        if(sent)
        {
            campaign.amountCollected = campaign,amountCollected + amount;

        }
     }
     funtion getDonators(unint256_id)view public return(address[] memory,unint256[] memory){
        return (campaigns[_id].donators,campaigns[_id].donations);
     }
     funtion getCampaign()public view return (campaign[] memory) {
        campaigns[] memory allcampaigns = new campaign[](numberOfcampaigns);
         for(unint256 i = 0;i< numberOfcampaigns;i++){
            campaign storage item = campaigns[i];

            allcampaigns[i] = item;
         }
         return all Campaigns;
     }

   
}