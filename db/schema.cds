namespace RiskManagement;

using { BusinessPartnerA2X } from '../srv/external/BusinessPartnerA2X.cds';

entity Risks
{
    key ID : UUID;
    title : String(100);
    prio : String(5);
    desc : String(100);
    impact : Integer;
    criticality : Integer;
    migitation : Association to one Migitations;
    supplier : Association to one BusinessPartnerA2X.A_BusinessPartner;
}

entity Migitations
{
    key ID : UUID;
    createdAt : String(100);
    createdBy : String(100);
    description : String(100);
    owner : String(100);
    timeline : String(100);
    risks : Association to many Risks on risks.migitation = $self;
}
