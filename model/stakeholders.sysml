// Who has a stake in the system. The activity Identify stakeholders reads and
// changes this file in place. Edits by hand are kept.
package Stakeholders {
    private import ScalarValues::*;
    private import Project::*;

    enum def StakeRelation {
        doc /* How a stakeholder relates to the system. */
        enum affected { doc /* Affected by the system. */ }
        enum influences { doc /* Able to influence the system. */ }
        enum supports { doc /* Supports a life cycle stage. */ }
    }

    abstract part def Stakeholder {
        doc /* A role with a stake in the system of interest. */
    }

    abstract part def Customer :> Stakeholder {
        doc /* A person or organization who uses the product or is directly affected by it. */
    }

    abstract part def InternalStakeholder :> Stakeholder {
        doc /* A role inside the team that develops the product. */
    }

    abstract part def RegulatoryStakeholder :> Stakeholder {
        doc /* A body that decides whether the product may be placed on the market. */
    }

    abstract part def OtherStakeholder :> Stakeholder {
        doc /* A stakeholder in none of the other categories. */
    }

    part def Patient :> Customer {
        doc /* Person at risk of acute ischemic injury to the spinal cord, for example during thoracic aortic surgery, who receives the localized cooling. */
        attribute relation : StakeRelation = StakeRelation::affected;
        attribute interacts : Boolean = true;
    }

    part def Surgeon :> Customer {
        doc /* Lead clinician of the procedure. Decides whether to cool and whether cooling continues after a transfer, and places or oversees placement of the catheter. */
        attribute relation : StakeRelation = StakeRelation::affected;
        attribute interacts : Boolean = true;
    }

    part def Anesthesiologist :> Customer {
        doc /* Main operator of the device during the case. Sets the target temperature, watches the patient and the device status, and stops therapy. */
        attribute relation : StakeRelation = StakeRelation::affected;
        attribute interacts : Boolean = true;
    }

    part def CatheterSupplier :> OtherStakeholder {
        doc /* Sage Product Design. Designs the multi-lumen cooling catheter that the device connects to. */
        attribute relation : StakeRelation = StakeRelation::supports;
        attribute interacts : Boolean = false;
    }

    part def RegulatoryAuthority :> RegulatoryStakeholder {
        doc /* Decides whether the device may be placed on the market. The verification records of this project follow ISO 13485 7.3.6 and 21 CFR 820.30(f). */
        attribute relation : StakeRelation = StakeRelation::influences;
        attribute interacts : Boolean = false;
    }

    part def DevelopmentTeam :> InternalStakeholder {
        doc /* CoolSpine LLC and the MIT team. Designs, builds, and verifies the device. */
        attribute relation : StakeRelation = StakeRelation::supports;
        attribute interacts : Boolean = false;
    }

    part def OperationalContext {
        doc /* The system of interest and the stakeholders around it. */
        part coolSpine : CoolSpine;
        part patient : Patient;
        part surgeon : Surgeon;
        part anesthesiologist : Anesthesiologist;
        part catheterSupplier : CatheterSupplier;
        part regulatoryAuthority : RegulatoryAuthority;
        part developmentTeam : DevelopmentTeam;
    }
}
