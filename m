Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364046;
	b=zrAHqweDf+5yyhccC7Qi7AAXwFRFFF/Qhr4/OG+fngduRHhgrLuD1oWGpNzhi6NUqlaX
	 4WR4dDEYtuH+Bq3xxL1EW4D0JzzocSMzWQue0WlwO0PrnClQNwEOlwJNLsc8icDvzvmVi
	 xKpWyJLY/rSePtFaenDaKvgyloMlNGPVKrfdJP8t0DtqtgfiKlGMQQQM2Jkxy+DyOAI5w
	 SwLElyOwTDnkE03Gacqyd6U5UkCJ5w8qXlcOp0or6S8tlwq/ffWq/Kw3vUO4XMr4o0I/O
	 ssBPkVpBp5eBoFx2A0sxZk9uggwsZZmppWIojB+uAHzXTJ38TOAm2Bt0H5fFtJ5/tCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364046;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TSQ8RDqHTzTIRJsUe2MLSY3JHSBpEM0CnzxC+xPS/3o=;
	b=yHGwzk/KaVabOOXPhYoK2op20chxLx9O6bA7mtemDcB3ele5/ZgT3gWIUkBM0sYA5N86
	 zQgIxMP9ZZBTUYZwmomicjOkE3XhE0uP4YOQ/XnccVuI+egp3CZybAua8ZJ82KyL3NsFO
	 6/eMVUCupNHDg5kipJYwGn1WBByvWDWiYH2k/ZxG3KfEsIVw7v6l1AKtXa9y9vmAMC4zy
	 Q7QL8s+ntmC5h9LGzvnuJQo3MMIb1pWQbEv6rAfhPqsSofzDVfzYcnGTAsYjSUUsGaPHV
	 xKowpvHqQuj8ZG4PJq+5sB0B1XwqMXTmCpkrBsHnnVz9Wyj2wezKnSxgFb1c53R4fnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nzQR+frj;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C981D606A6A1;
	Tue, 15 Dec 2026 19:47:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C981D606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nzQR+frj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797364046; x=1828900046;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=kYdYAGDg0mhEun3sBrVH4ewGiVuEp9b8HvzBNxw+alU=;
  b=nzQR+frjafkBhP8tw+0hG2wroUh+sHCzJGHb4be2mvgrEP1tK8ZIDt5k
   KDMB+zfIBhcmR+N+GiIzBLlrh97eayIc0UHrd1sVmCUDcHrUWt4RjD+8R
   bIvMuBbRYrYySv7GabnbUzkp2e3NlUIuHO0lCFAjqEH0HO9+i7WUdZfCu
   yjoRHPkvlH1dcbyKO//vkRarM4W32XkmpZrspbvrsr7GkrTucAIck7//k
   bM9z2YHQR5wrsWKzJsJLXU0DVipokuWayETANuJoM6fxVc4bODpKHYg7C
   PsXHFXEoUTFWwAqQ++xLyiuh2i5V4sRcjnL2bE9W1vOlNcqyYQC5t2UV4
   Q==;
X-CSE-ConnectionGUID: TNN++AVpQXqEeqt+mFAI2Q==
X-CSE-MsgGUID: 3SMfdYf8SAGnvpleldIrww==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="144234"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="144234"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 11:47:22 -0800
X-CSE-ConnectionGUID: k0tjlnv+SWKwtLLvoy4OCQ==
X-CSE-MsgGUID: TmyKVze/T4mUTxE+kigBaQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17056777"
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
Subject: [PATCH v2 10/14] perf/x86/intel/uncore: Drop redundant SPR_UNCORE_PCI_COMMON_FORMAT()
Date: Tue, 15 Dec 2026 12:35:19 -0700
Message-ID: <20261215193523.985078-11-zide.chen@intel.com>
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

All discovered PCI types automatically inherit ctl_offs8 = 1 from
uncore_update_uncore_type().

Because spr_uncore_m3upi is the only type using
SPR_UNCORE_PCI_COMMON_FORMAT() that bypasses discovery, assign
ctl_offs8 explicitly on spr_uncore_m3upi (matching spr_uncore_upi),
switch discovered types to SPR_UNCORE_COMMON_FORMAT(), and drop
SPR_UNCORE_PCI_COMMON_FORMAT().

No functional change intended.

Signed-off-by: Zide Chen <zide.chen@intel.com>
---
v2:
- New patch in v2, split out from dropping spr_uncore_pci_ops. (Sashiko)
---
 arch/x86/events/intel/uncore_snbep.c | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index 0c4aa7d4bec7..b5f8d621f6f0 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -5938,12 +5938,8 @@ static struct intel_uncore_type spr_uncore_imc = {
 	.event_descs		= spr_uncore_imc_events,
 };
 
-#define SPR_UNCORE_PCI_COMMON_FORMAT()			\
-	SPR_UNCORE_COMMON_FORMAT(),			\
-	.ctl_offs8		= 1
-
 static struct intel_uncore_type spr_uncore_m2m = {
-	SPR_UNCORE_PCI_COMMON_FORMAT(),
+	SPR_UNCORE_COMMON_FORMAT(),
 	.name			= "m2m",
 };
 
@@ -6088,7 +6084,8 @@ static struct intel_uncore_type spr_uncore_upi = {
 };
 
 static struct intel_uncore_type spr_uncore_m3upi = {
-	SPR_UNCORE_PCI_COMMON_FORMAT(),
+	SPR_UNCORE_COMMON_FORMAT(),
+	.ctl_offs8		= 1,
 	.ops			= &intel_generic_uncore_pci_ops,
 	.name			= "m3upi",
 	.type_id		= UNCORE_SPR_M3UPI,
@@ -6500,22 +6497,22 @@ static struct intel_uncore_type gnr_uncore_imc = {
 };
 
 static struct intel_uncore_type gnr_uncore_pciex8 = {
-	SPR_UNCORE_PCI_COMMON_FORMAT(),
+	SPR_UNCORE_COMMON_FORMAT(),
 	.name			= "pciex8",
 };
 
 static struct intel_uncore_type gnr_uncore_pciex16 = {
-	SPR_UNCORE_PCI_COMMON_FORMAT(),
+	SPR_UNCORE_COMMON_FORMAT(),
 	.name			= "pciex16",
 };
 
 static struct intel_uncore_type gnr_uncore_upi = {
-	SPR_UNCORE_PCI_COMMON_FORMAT(),
+	SPR_UNCORE_COMMON_FORMAT(),
 	.name			= "upi",
 };
 
 static struct intel_uncore_type gnr_uncore_b2upi = {
-	SPR_UNCORE_PCI_COMMON_FORMAT(),
+	SPR_UNCORE_COMMON_FORMAT(),
 	.name			= "b2upi",
 };
 
@@ -6525,7 +6522,7 @@ static struct intel_uncore_type gnr_uncore_b2hot = {
 };
 
 static struct intel_uncore_type gnr_uncore_b2cmi = {
-	SPR_UNCORE_PCI_COMMON_FORMAT(),
+	SPR_UNCORE_COMMON_FORMAT(),
 	.name			= "b2cmi",
 };
 
-- 
2.56.1

