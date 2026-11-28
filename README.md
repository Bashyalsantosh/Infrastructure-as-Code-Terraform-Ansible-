# Infrastructure-as-Code-Terraform-Ansible-
# NRB-style Infrastructure as Code Lab (Terraform + Ansible)

![CI](https://github.com/Bashyalsantosh/<रिपो-नाम>/actions/workflows/ci.yml/badge.svg)

केन्द्रीय बैंक जस्तो नियमन भएको वातावरणमा VM प्रोभिजनिङ र OS hardening लाई
कोड, review र audit trail मार्फत स्वचालित गर्ने KVM/libvirt ल्याब।
> यो शैक्षिक ल्याब हो। यसमा कुनै वास्तविक NRB सिस्टम वा डेटा छैन।

## Architectre|
|---|---|---|
| Terraform | 1.11 | VM/नेटवर्क |
| libvirt provider | ~> 0.7.6 | KVM |
| Ansible | (संस्करण) | Hardening |
| Lynis / OpenSCAP | | CIS जाँच |
| MinIO | | Remote state |
| GitHub Actions | | CI |

## चलाउने तरिका
1. `docs/ubuntu-host-setup.md` र `docs/ssh-key-setup.md`
2. `cd terraform && terraform init && terraform apply`
3. `cd ansible && ansible-playbook site.yml`


- Root login र password SSH बन्द, किनभने ...
- State Git मा होइन, MinIO (locking सहित) मा, किनभने ...
- PR र CI बिना `main` मा परिवर्तन हुँदैन

## नतिजा
| जाँच | अघि | पछि |
|---|---|---|
| Lynis hardening index | ?? | ?? |
| OpenSCAP CIS pass % | ?? | ?? |

(स्क्रिनसट `docs/images/` मा)

## सिकेका पाठ र अर्को चरण
Molecule परीक्षण, Packer golden image, Vault एकीकरण
