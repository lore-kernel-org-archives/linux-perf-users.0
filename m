Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364047;
	b=t1iE7NIF13nyngGOF/9+bxygLSRmJl6EjEUOnKETdp3AMOiKKng8mnNEgydDjE1wYdG9
	 9Uc868zK1MKzQS8ywR4WXXlw5hQlgq50/ZrDZj1k49oB+enj0grIlPvd2aA6aNJLzP0ia
	 DvjvonBOY41XTPCXRBKWbifYe+9VolOdY18JCdQ1vJggPj+2BkgO5s5lWjtdkLdzIdrkg
	 J8vCEUaNJeFv0DF/OIiyYAmKNm9MP0vgTpHVIhRNXUqeQID3JcqTIX/t8N4YPsb0NhH5V
	 EPT0cBzvGxSct0JKcmbTsDQ+u2NKprYeolmnT3Fsho6LMz/rJfgMLK1Ig04QPoba3uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364047;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cDyyY4w5Q4uLDDnCLYmQoGgdTXc0R/9ISSctGq+BIiw=;
	b=ZS8klNciPbvNkS2XkItHlv3noFPxeQf18rQLKSYNgz2zHtpg16IU9ZIIOsRV1GMFs80k
	 Ki8/APoNPwQO8huM+TY2OAv0rE5Om3VQxxhbqwasyGp8U6oPBhnLQXt22T4TjpUr+m9Se
	 gzgr4YDfzPBookay0UNxxcsixT2Ci6/Vj2PFtj1FRDjwHy5KgYRFKyf4dFX653AdKCplG
	 k6vgHCeBcPSNC/JntLhmJiQHSt+1bi/X0wq3z1+axG+zxwOyg0iBYDwfw0XYJi46davTB
	 S7yQtgkuJMPS0dBD4HoFi/4e5JtiG8qhRFlxpfvSMrpy8norziQyJXh/QuFqg6LkvWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KD1CyFNk;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87E7D606A6B7;
	Tue, 15 Dec 2026 19:47:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87E7D606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KD1CyFNk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797364047; x=1828900047;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=EJvgiC4C+Z7grXc5BP6IsIYIK658ZDaWtlWYeib+ajg=;
  b=KD1CyFNkydaXdgvA5v28ojPRDoxsC2ENkC6+c8wHhm5H28rniVpY1AsS
   0HlKCazymP8G1yCg1e3k3BoHL4fzvrAxCHOi5Zifd3yAWVxetZLqqqrcv
   eK0dMmPO9nihJVj1pKDB0wvLkfb9rI+sN7b6aWPM66HUzxm/OBGp0hIfG
   Cjvkbx+0SlC6t8yIFY6e3xxi9XYcaSEPZg3RIxXNMnzqmUfWvTTXeUpLY
   yDjbhAF/PWyzvIUUYVzKqejvXLl5E7o7RIkEsHhvFF4pb76sdiHc0JmFz
   Va43YQq3ELIdoYYXEWACXN9fwLrG1BANAk0ViI/Cm8cVIwG85fExsp6jJ
   A==;
X-CSE-ConnectionGUID: MTdJYNxyRQy39kZ0d8JDZQ==
X-CSE-MsgGUID: oB4pl7gvT3mUf7PDoOsw8A==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="144252"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="144252"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 11:47:23 -0800
X-CSE-ConnectionGUID: Qi+i5l8oTxalHFJVHRtSTw==
X-CSE-MsgGUID: OvikYDhGSnSiTMeHv5EdIA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17056786"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 11:47:22 -0800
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
Subject: [PATCH v2 13/14] perf/x86/intel/uncore: Consolidate SKX, SNR and ICX PCI uncore ops
Date: Tue, 15 Dec 2026 12:35:22 -0700
Message-ID: <20261215193523.985078-14-zide.chen@intel.com>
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

Now that ivbep_uncore_pci_init_box() uses uncore_pci_box_ctl() and
the counter control stride is tracked via ctl_offs8 in struct
intel_uncore_type, customized PCI ops for SKX, SNR and ICX become
redundant with ivbep_uncore_pci_ops.

Switch the SKX UPI/M2M, SNR M2M and ICX UPI/M2M types to
ivbep_uncore_pci_ops and drop their custom init_box and ops.

No functional change intended.

Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore_snbep.c | 61 +++-------------------------
 1 file changed, 5 insertions(+), 56 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index cacc36a9512a..aab7abfa69b8 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -4172,23 +4172,6 @@ static const struct attribute_group skx_upi_uncore_format_group = {
 	.attrs = skx_upi_uncore_formats_attr,
 };
 
-static int skx_upi_uncore_pci_init_box(struct intel_uncore_box *box)
-{
-	struct pci_dev *pdev = box->pci_dev;
-
-	return pci_write_config_dword(pdev, uncore_pci_box_ctl(box),
-				      IVBEP_PMON_BOX_CTL_INT);
-}
-
-static struct intel_uncore_ops skx_upi_uncore_pci_ops = {
-	.init_box	= skx_upi_uncore_pci_init_box,
-	.disable_box	= snbep_uncore_pci_disable_box,
-	.enable_box	= snbep_uncore_pci_enable_box,
-	.disable_event	= snbep_uncore_pci_disable_event,
-	.enable_event	= snbep_uncore_pci_enable_event,
-	.read_counter	= snbep_uncore_pci_read_counter,
-};
-
 static umode_t
 skx_upi_mapping_visible(struct kobject *kobj, struct attribute *attr, int die)
 {
@@ -4326,7 +4309,7 @@ static struct intel_uncore_type skx_uncore_upi = {
 	.event_mask_ext = SKX_UPI_CTL_UMASK_EXT,
 	.box_ctl	= SKX_UPI_PCI_PMON_BOX_CTL,
 	.ctl_offs8	= 1,
-	.ops		= &skx_upi_uncore_pci_ops,
+	.ops		= &ivbep_uncore_pci_ops,
 	.format_group	= &skx_upi_uncore_format_group,
 	.attr_update	= skx_upi_attr_update,
 	.get_topology	= skx_upi_get_topology,
@@ -4334,23 +4317,6 @@ static struct intel_uncore_type skx_uncore_upi = {
 	.cleanup_mapping = skx_upi_cleanup_mapping,
 };
 
-static int skx_m2m_uncore_pci_init_box(struct intel_uncore_box *box)
-{
-	struct pci_dev *pdev = box->pci_dev;
-
-	return pci_write_config_dword(pdev, SKX_M2M_PCI_PMON_BOX_CTL,
-				      IVBEP_PMON_BOX_CTL_INT);
-}
-
-static struct intel_uncore_ops skx_m2m_uncore_pci_ops = {
-	.init_box	= skx_m2m_uncore_pci_init_box,
-	.disable_box	= snbep_uncore_pci_disable_box,
-	.enable_box	= snbep_uncore_pci_enable_box,
-	.disable_event	= snbep_uncore_pci_disable_event,
-	.enable_event	= snbep_uncore_pci_enable_event,
-	.read_counter	= snbep_uncore_pci_read_counter,
-};
-
 static struct intel_uncore_type skx_uncore_m2m = {
 	.name		= "m2m",
 	.num_counters   = 4,
@@ -4361,7 +4327,7 @@ static struct intel_uncore_type skx_uncore_m2m = {
 	.event_mask	= SNBEP_PMON_RAW_EVENT_MASK,
 	.box_ctl	= SKX_M2M_PCI_PMON_BOX_CTL,
 	.ctl_offs8	= 1,
-	.ops		= &skx_m2m_uncore_pci_ops,
+	.ops		= &ivbep_uncore_pci_ops,
 	.format_group	= &skx_uncore_format_group,
 };
 
@@ -4844,23 +4810,6 @@ void snr_uncore_cpu_init(void)
 	uncore_msr_uncores = snr_msr_uncores;
 }
 
-static int snr_m2m_uncore_pci_init_box(struct intel_uncore_box *box)
-{
-	struct pci_dev *pdev = box->pci_dev;
-	int box_ctl = uncore_pci_box_ctl(box);
-
-	return pci_write_config_dword(pdev, box_ctl, IVBEP_PMON_BOX_CTL_INT);
-}
-
-static struct intel_uncore_ops snr_m2m_uncore_pci_ops = {
-	.init_box	= snr_m2m_uncore_pci_init_box,
-	.disable_box	= snbep_uncore_pci_disable_box,
-	.enable_box	= snbep_uncore_pci_enable_box,
-	.disable_event	= snbep_uncore_pci_disable_event,
-	.enable_event	= snbep_uncore_pci_enable_event,
-	.read_counter	= snbep_uncore_pci_read_counter,
-};
-
 static struct attribute *snr_m2m_uncore_formats_attr[] = {
 	&format_attr_event.attr,
 	&format_attr_umask_ext3.attr,
@@ -4886,7 +4835,7 @@ static struct intel_uncore_type snr_uncore_m2m = {
 	.event_mask_ext	= SNR_M2M_PCI_PMON_UMASK_EXT,
 	.box_ctl	= SNR_M2M_PCI_PMON_BOX_CTL,
 	.ctl_offs8	= 1,
-	.ops		= &snr_m2m_uncore_pci_ops,
+	.ops		= &ivbep_uncore_pci_ops,
 	.format_group	= &snr_m2m_uncore_format_group,
 };
 
@@ -5435,7 +5384,7 @@ static struct intel_uncore_type icx_uncore_m2m = {
 	.event_mask_ext	= SNR_M2M_PCI_PMON_UMASK_EXT,
 	.box_ctl	= SNR_M2M_PCI_PMON_BOX_CTL,
 	.ctl_offs8	= 1,
-	.ops		= &snr_m2m_uncore_pci_ops,
+	.ops		= &ivbep_uncore_pci_ops,
 	.format_group	= &snr_m2m_uncore_format_group,
 };
 
@@ -5535,7 +5484,7 @@ static struct intel_uncore_type icx_uncore_upi = {
 	.event_mask_ext = ICX_UPI_CTL_UMASK_EXT,
 	.box_ctl	= ICX_UPI_PCI_PMON_BOX_CTL,
 	.ctl_offs8	= 1,
-	.ops		= &skx_upi_uncore_pci_ops,
+	.ops		= &ivbep_uncore_pci_ops,
 	.format_group	= &icx_upi_uncore_format_group,
 	.attr_update	= icx_upi_attr_update,
 	.get_topology	= icx_upi_get_topology,
-- 
2.56.1

