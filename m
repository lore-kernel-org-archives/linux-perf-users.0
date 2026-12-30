Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648390;
	b=Gh3H2/e91bkFbhN5BNu+BJRSGXlCSVJrl1UTnDI2xY2xurWcZXxXXF4W6o58fjr9AmKb
	 duXMF1Dt/Yh+eYgmhPgTeARaWFS+bfCyxkzPcZas2Bl/EtoN7s9i4pQw11ZTtrh2ARDPK
	 iKf7zpTpsr4ZesEkOEpcbGnKOV3trblUjdKQbsUWTWNUpYq9AlY4aDkMBPplNeFLOnKnb
	 iaI6UjJ4bgBzsJv4qT6NV0VO1+PiNVrZE14U4EbVnTXbm+AfvCKqqHXKaYlQq3DgNbs78
	 DtTqf2fz2XgscHDuI1CoFP80FZG1sOV1dcse8ZoZTFrjis/rNTKyq6NrZGt3p/dZi5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648390;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B6jLRLE41CgOM1t9EYyldsdovgi/zQnUJB5Wkk7psRs=;
	b=y5elQVLfHV9zEFcKd3QqpZeocLhJWn/ghVze5BfeTe2IVcykExP77ELGzyj1ck7Cb5qi
	 UZWZVKOtv5qpFPp/z75OZgMTfohG5ZR58FNGR0qPV4YnSYWMPsgbWgpwCTTyoprCKoDDg
	 H7SSpzffYUuJqbqyXdubagZQ6zxiS+iujROCwqo/Gg472EUAc+Xa+ilAmcVPG2udo3Gl9
	 D1CtvP976B7u5ufVECluwGQxvkckjHM2YaDNA6dDBSFPddCF0pf8ajt4dAXXrYSfjZ5Wf
	 sOsoswOlRvvN+Y0XuqVLP8SrTBvOMVXqYOUP+Vp3MKp+OXTdHCnTvPG8xoDC7XmnFRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eXmEiYVv;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D67360A382F;
	Wed, 30 Dec 2026 16:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D67360A382F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eXmEiYVv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798648390; x=1830184390;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=B6jLRLE41CgOM1t9EYyldsdovgi/zQnUJB5Wkk7psRs=;
  b=eXmEiYVvLBh0N0PQxfAm1cq++AWQb02T2uMbeWvC/3e0jI5Y2D4Dmdnw
   Bl/19rm6Wcc90QLcMTiqsuh2wSWxx3wrYYmmnT5KqpnORKhn/P6JsVq3F
   DYr0eznQTfIQVrDbc01VlZiITvJ/8iHqVbrmT7Cyd6vDWIED+Z2aRHuMF
   B28Z1+dDp80Jp5Sy1hKfkjuplZ/zLSU59/6OFmxvNdTKBOjkLx8gt0Ql4
   zbVr3c2+J6p/0pp8KMX4hvQvelzwMzRgxtPu5EmoQjCiOOfKOrQknoRCr
   4BqRLizX5T27kgt8YzosyUDost+J4WLHwxhWwPos6OGh8ygUzIClaAiao
   w==;
X-CSE-ConnectionGUID: 4/7rkAZzRh+jfxDru1QXRw==
X-CSE-MsgGUID: Oi1zGd4/RH2x9aJPwWI0SQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7492698"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7492698"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:07 -0800
X-CSE-ConnectionGUID: e4X/BmeCQuKCwdvVcKcwmQ==
X-CSE-MsgGUID: ClFXz/AeQRGk9ZQKJ3K8Xw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20690448"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:06 -0800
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
Subject: [PATCH v2 18/23] perf/x86/intel/uncore: Fix pmu_alloc_topology() cleanup
Date: Wed, 30 Dec 2026 09:20:12 -0700
Message-ID: <20261230162017.511945-19-zide.chen@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230162017.511945-1-zide.chen@intel.com>
References: <20261230162017.511945-1-zide.chen@intel.com>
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

In pmu_alloc_topology(), an allocation failure of topology[die] jumps to
the cleanup label with topology[die] still NULL, causing an immediate
NULL pointer dereference when unwinding topology[die][idx].

Check topology[die] is non-NULL before freeing its entries to fix this
theoretical bug.

Fixes: 4d13be8ab5d4 ("perf/x86/intel/uncore: Generalize IIO topology support")
Signed-off-by: Zide Chen <zide.chen@intel.com>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
 arch/x86/events/intel/uncore_snbep.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index 37667b2c3642..8b493016659e 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -3777,6 +3777,9 @@ static int pmu_alloc_topology(struct intel_uncore_type *type, int topology_type)
 	return 0;
 clear:
 	for (; die >= 0; die--) {
+		if (!topology[die])
+			continue;
+
 		for (idx = 0; idx < type->num_boxes; idx++)
 			kfree(topology[die][idx].untyped);
 		kfree(topology[die]);
-- 
2.56.1

