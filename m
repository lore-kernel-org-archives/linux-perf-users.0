Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364045;
	b=fk6Tsl9tkhKNWrnkm6BAhpHN8qezMmGRPihOHnPzftt92wl0mDUCaWzM/xWexUXoK9OR
	 W5x8tGvQx4eTdbKqMgZFhbsALAXIW0wA0usBCfmr/JnYB3PtEDVhYmcrtdKvPM0peaubr
	 Fl/4Pp+tlvG4FEWSpnI8EEsIZoZKi5LudsJayi4rxLM53LIwJ0c4vck7YS1t3jERMkr+L
	 /Ra4F0KgtgDzbV34UjFvKo5JdXJlJXYuGMuhucUm6caI5rABvubKvKEnPpgwcTNDbB2bN
	 l2rhVNwmYydn5M7fX54iHpDNH651gOag0hxKClK3N26TTv5hplEOC+M94rCTGj/dXUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364045;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iyf65aPQdSqYNxVmhKQyoKWiS0fZZS0pgv1J2BoslT0=;
	b=JR3xiTi2ku+ckjHjHmJQ1cZJYdEVGitl37AFgfpEKSfACdSyUY3yYHh3tR20BgYgxdWO
	 E3Qn6hqqFQl3dD4i0SXtDdM5WUt1++LCQI4zMQkA1W2BTlxOmt5Zns/BOleI4qvsBG4uu
	 c30caH0ny/QX9Yv30+cU/7Ju1ZJOA8p8eIc0BLs9oO6ZCeekZUpatotJOoBqWwdL5UC1j
	 S8pIy3aX+MqhuAN/RnMnHPooUbd7othmAR8TGdWT41LGaMenWyArFAYMWY7m13eE2v8tY
	 BTNDkgHqs6GvqgE0LIIcXM5T3H14UvI5NGNYBp4D+BC2gCIX6B+oDhy8s3au8joTIUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JDyuyRxh;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EEB7606A334;
	Tue, 15 Dec 2026 19:47:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EEB7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JDyuyRxh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797364045; x=1828900045;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Y9AdJ/IwTXmckMSLh3/LVChsyjQyUtZX05Acjn51kjc=;
  b=JDyuyRxh30CMo2mG9nxys/5H1xSKbaqVd4wr24Qn+bF4TOzt9MHPsESp
   j4607iFSlJgLpm58y3JJZQ/r8Y7Ku3qC3TBxlp42L9veO20A7Qjj9sP4p
   xoe0BwP5/beQKvWDmKWReQjiriOkA9WKyuvT/3XurI47lqQR+bBQFwEzg
   WenuZ+ozy3rbH1LHEnWBs8HsJDPuLiIK1zGPbXNoNd2NDXCuk9jFIFvVt
   OLFDlPJy7YQLYXZrniR49niM1kpI058xA3n1gtu+iyF68KNcki4NBpcdj
   Ze6zRxILk/+b/Us2inz4vuCoe2ShO7+dYl0scemElz2J7NxQfzUe+RdHZ
   w==;
X-CSE-ConnectionGUID: uZHxbstJQ0+Ii82o9EpDsw==
X-CSE-MsgGUID: VhcNBlZmTkuFqmD2g6ZA7Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="144204"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="144204"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 11:47:22 -0800
X-CSE-ConnectionGUID: +bcRtaD8REipEFRfI22FDQ==
X-CSE-MsgGUID: GYvXszbaTjyt9UrT86HU6g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17056758"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 11:47:21 -0800
From: Zide Chen <zide.chen@intel.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Andi Kleen <ak@linux.intel.com>,
	Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	Zide Chen <zide.chen@intel.com>
Subject: [PATCH v2 04/14] perf/x86/intel/uncore: Replace CTL_OFFS8 box flag with type flag
Date: Tue, 15 Dec 2026 12:35:13 -0700
Message-ID: <20261215193523.985078-5-zide.chen@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215193523.985078-1-zide.chen@intel.com>
References: <20261215193523.985078-1-zide.chen@intel.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Setting UNCORE_BOX_FLAG_CTL_OFFS8 during runtime box initialization
requires custom init_box callbacks, leading to unnecessary custom ops.

Counter control register stride is a static architectural property of
the PMU type, not dynamic runtime state of a box instance. Replacing
UNCORE_BOX_FLAG_CTL_OFFS8 with a 1-bit ctl_offs8 field in struct
intel_uncore_type is not only more accurate, but also allows the stride
to be handled in a more generic way.

Since all discovered PCI types have an 8-byte stride, set ctl_offs8 = 1
in uncore_update_uncore_type(), and set it in all other types whose
boxes currently carry the UNCORE_BOX_FLAG_CTL_OFFS8 flag.

This allows spr_uncore_mmio_offs8_init_box() and the associated ops
to be dropped, paving the way for more generic handling of 8-byte
stride MMIO boxes in DMR and other future platforms.

No functional change intended.

Signed-off-by: Zide Chen <zide.chen@intel.com>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
v2:
- Collected Reviewed-by tag from Dapeng Mi.
---
 arch/x86/events/intel/uncore.h           |  7 +++---
 arch/x86/events/intel/uncore_discovery.c |  2 +-
 arch/x86/events/intel/uncore_snbep.c     | 31 +++++++++---------------
 3 files changed, 15 insertions(+), 25 deletions(-)

diff --git a/arch/x86/events/intel/uncore.h b/arch/x86/events/intel/uncore.h
index c8dfa2d21bfd..c88949387b7c 100644
--- a/arch/x86/events/intel/uncore.h
+++ b/arch/x86/events/intel/uncore.h
@@ -91,6 +91,7 @@ struct intel_uncore_type {
 	unsigned num_shared_regs:8;
 	unsigned single_fixed:1;
 	unsigned pair_ctr_ctl:1;
+	unsigned ctl_offs8:1;	/* counter control registers are 8 bytes apart */
 	union {
 		u64 *msr_offsets;
 		u64 *pci_offsets;
@@ -197,10 +198,8 @@ struct intel_uncore_box {
 #define CFL_UNC_CBO_7_PER_CTR0			0xf76
 
 #define UNCORE_BOX_FLAG_INITIALIZED		0
-/* event config registers are 8-byte apart */
-#define UNCORE_BOX_FLAG_CTL_OFFS8		1
 /* CFL 8th CBOX has different MSR space */
-#define UNCORE_BOX_FLAG_CFL8_CBOX_MSR_OFFS	2
+#define UNCORE_BOX_FLAG_CFL8_CBOX_MSR_OFFS	1
 
 struct uncore_event_desc {
 	struct device_attribute attr;
@@ -327,7 +326,7 @@ static inline unsigned uncore_pci_fixed_ctr(struct intel_uncore_box *box)
 static inline
 unsigned uncore_pci_event_ctl(struct intel_uncore_box *box, int idx)
 {
-	if (test_bit(UNCORE_BOX_FLAG_CTL_OFFS8, &box->flags))
+	if (box->pmu->type->ctl_offs8)
 		return idx * 8 + box->pmu->type->event_ctl;
 
 	return idx * 4 + box->pmu->type->event_ctl;
diff --git a/arch/x86/events/intel/uncore_discovery.c b/arch/x86/events/intel/uncore_discovery.c
index 94012d85b7eb..93f5519dc676 100644
--- a/arch/x86/events/intel/uncore_discovery.c
+++ b/arch/x86/events/intel/uncore_discovery.c
@@ -585,7 +585,6 @@ int intel_generic_uncore_pci_init_box(struct intel_uncore_box *box)
 	if (!box_ctl)
 		return -ENODEV;
 
-	__set_bit(UNCORE_BOX_FLAG_CTL_OFFS8, &box->flags);
 	return pci_write_config_dword(box->pci_dev, box_ctl,
 				      GENERIC_PMON_BOX_CTL_INT);
 }
@@ -746,6 +745,7 @@ static bool uncore_update_uncore_type(enum uncore_access_type type_id,
 		break;
 	case UNCORE_ACCESS_PCI:
 		uncore->ops = &generic_uncore_pci_ops;
+		uncore->ctl_offs8 = 1;
 		break;
 	case UNCORE_ACCESS_MMIO:
 		uncore->ops = &generic_uncore_mmio_ops;
diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index 583082e808f2..755876b0dbbd 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -4178,7 +4178,6 @@ static int skx_upi_uncore_pci_init_box(struct intel_uncore_box *box)
 {
 	struct pci_dev *pdev = box->pci_dev;
 
-	__set_bit(UNCORE_BOX_FLAG_CTL_OFFS8, &box->flags);
 	return pci_write_config_dword(pdev, uncore_pci_box_ctl(box),
 				      IVBEP_PMON_BOX_CTL_INT);
 }
@@ -4328,6 +4327,7 @@ static struct intel_uncore_type skx_uncore_upi = {
 	.event_mask	= SNBEP_PMON_RAW_EVENT_MASK,
 	.event_mask_ext = SKX_UPI_CTL_UMASK_EXT,
 	.box_ctl	= SKX_UPI_PCI_PMON_BOX_CTL,
+	.ctl_offs8	= 1,
 	.ops		= &skx_upi_uncore_pci_ops,
 	.format_group	= &skx_upi_uncore_format_group,
 	.attr_update	= skx_upi_attr_update,
@@ -4340,7 +4340,6 @@ static int skx_m2m_uncore_pci_init_box(struct intel_uncore_box *box)
 {
 	struct pci_dev *pdev = box->pci_dev;
 
-	__set_bit(UNCORE_BOX_FLAG_CTL_OFFS8, &box->flags);
 	return pci_write_config_dword(pdev, SKX_M2M_PCI_PMON_BOX_CTL,
 				      IVBEP_PMON_BOX_CTL_INT);
 }
@@ -4363,6 +4362,7 @@ static struct intel_uncore_type skx_uncore_m2m = {
 	.event_ctl	= SKX_M2M_PCI_PMON_CTL0,
 	.event_mask	= SNBEP_PMON_RAW_EVENT_MASK,
 	.box_ctl	= SKX_M2M_PCI_PMON_BOX_CTL,
+	.ctl_offs8	= 1,
 	.ops		= &skx_m2m_uncore_pci_ops,
 	.format_group	= &skx_uncore_format_group,
 };
@@ -4851,7 +4851,6 @@ static int snr_m2m_uncore_pci_init_box(struct intel_uncore_box *box)
 	struct pci_dev *pdev = box->pci_dev;
 	int box_ctl = uncore_pci_box_ctl(box);
 
-	__set_bit(UNCORE_BOX_FLAG_CTL_OFFS8, &box->flags);
 	return pci_write_config_dword(pdev, box_ctl, IVBEP_PMON_BOX_CTL_INT);
 }
 
@@ -4888,6 +4887,7 @@ static struct intel_uncore_type snr_uncore_m2m = {
 	.event_mask	= SNBEP_PMON_RAW_EVENT_MASK,
 	.event_mask_ext	= SNR_M2M_PCI_PMON_UMASK_EXT,
 	.box_ctl	= SNR_M2M_PCI_PMON_BOX_CTL,
+	.ctl_offs8	= 1,
 	.ops		= &snr_m2m_uncore_pci_ops,
 	.format_group	= &snr_m2m_uncore_format_group,
 };
@@ -4920,6 +4920,7 @@ static struct intel_uncore_type snr_uncore_pcie3 = {
 	.event_mask	= SKX_IIO_PMON_RAW_EVENT_MASK,
 	.event_mask_ext	= SKX_IIO_PMON_RAW_EVENT_MASK_EXT,
 	.box_ctl	= SNR_PCIE3_PCI_PMON_BOX_CTL,
+	.ctl_offs8	= 1,
 	.ops		= &snr_pcie3_uncore_pci_ops,
 	.format_group	= &skx_uncore_iio_format_group,
 };
@@ -5453,6 +5454,7 @@ static struct intel_uncore_type icx_uncore_m2m = {
 	.event_mask	= SNBEP_PMON_RAW_EVENT_MASK,
 	.event_mask_ext	= SNR_M2M_PCI_PMON_UMASK_EXT,
 	.box_ctl	= SNR_M2M_PCI_PMON_BOX_CTL,
+	.ctl_offs8	= 1,
 	.ops		= &snr_m2m_uncore_pci_ops,
 	.format_group	= &snr_m2m_uncore_format_group,
 };
@@ -5552,6 +5554,7 @@ static struct intel_uncore_type icx_uncore_upi = {
 	.event_mask	= SNBEP_PMON_RAW_EVENT_MASK,
 	.event_mask_ext = ICX_UPI_CTL_UMASK_EXT,
 	.box_ctl	= ICX_UPI_PCI_PMON_BOX_CTL,
+	.ctl_offs8	= 1,
 	.ops		= &skx_upi_uncore_pci_ops,
 	.format_group	= &icx_upi_uncore_format_group,
 	.attr_update	= icx_upi_attr_update,
@@ -5984,6 +5987,7 @@ static struct intel_uncore_ops spr_uncore_pci_ops = {
 
 #define SPR_UNCORE_PCI_COMMON_FORMAT()			\
 	SPR_UNCORE_COMMON_FORMAT(),			\
+	.ctl_offs8		= 1,			\
 	.ops			= &spr_uncore_pci_ops
 
 static struct intel_uncore_type spr_uncore_m2m = {
@@ -6023,25 +6027,9 @@ static struct intel_uncore_type spr_uncore_mdf = {
 	.name			= "mdf",
 };
 
-static int spr_uncore_mmio_offs8_init_box(struct intel_uncore_box *box)
-{
-	__set_bit(UNCORE_BOX_FLAG_CTL_OFFS8, &box->flags);
-	return intel_generic_uncore_mmio_init_box(box);
-}
-
-static struct intel_uncore_ops spr_uncore_mmio_offs8_ops = {
-	.init_box		= spr_uncore_mmio_offs8_init_box,
-	.exit_box		= uncore_mmio_exit_box,
-	.disable_box		= intel_generic_uncore_mmio_disable_box,
-	.enable_box		= intel_generic_uncore_mmio_enable_box,
-	.disable_event		= intel_generic_uncore_mmio_disable_event,
-	.enable_event		= spr_uncore_mmio_enable_event,
-	.read_counter		= uncore_mmio_read_counter,
-};
-
 #define SPR_UNCORE_MMIO_OFFS8_COMMON_FORMAT()			\
 	SPR_UNCORE_COMMON_FORMAT(),				\
-	.ops			= &spr_uncore_mmio_offs8_ops
+	.ctl_offs8		= 1
 
 static struct event_constraint spr_uncore_cxlcm_constraints[] = {
 	UNCORE_EVENT_CONSTRAINT(0x02, 0x0f),
@@ -6129,6 +6117,7 @@ static struct intel_uncore_type spr_uncore_upi = {
 	.event_mask		= SNBEP_PMON_RAW_EVENT_MASK,
 	.event_mask_ext		= SPR_RAW_EVENT_MASK_EXT,
 	.format_group		= &spr_uncore_raw_format_group,
+	.ctl_offs8		= 1,
 	.ops			= &spr_uncore_pci_ops,
 	.name			= "upi",
 	.attr_update		= spr_upi_attr_update,
@@ -6279,6 +6268,8 @@ static void uncore_type_customized_copy(struct intel_uncore_type *to_type,
 		to_type->num_shared_regs = from_type->num_shared_regs;
 	if (from_type->constraints)
 		to_type->constraints = from_type->constraints;
+	if (from_type->ctl_offs8)
+		to_type->ctl_offs8 = from_type->ctl_offs8;
 	if (from_type->ops)
 		to_type->ops = from_type->ops;
 	if (from_type->event_descs)
-- 
2.56.1

