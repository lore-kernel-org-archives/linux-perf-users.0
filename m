Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687702;
	b=UGaFicX/68KpZe/i2Dl19KX6WQOyU/n4izFn1eWMPjMG6DzAl2TI08CaEHwGjkRe6ngv
	 wOctbzjGz4a0mUTmpi+mCC1Fxc4nuJMN6J9F1R/yNen/gBZ06lfbuFohg3WEPkVv/xT2x
	 9PsgEVr7o6iA8yEXWI+3mp9mF/+oAnKAZdfJNNVbllQnYgHsI8MXjuG9RMvIXzeR3DQCv
	 Xi4yKQmzxXq6TyVVK/5jMOK9Dc/mdl6rCNoc46bbRn7LB0G28cnAvbKpnEwOkc0Ch9vBy
	 0cvnfl7Db3owYjzz6AZctGoIYAEbPsNk+RydcNdG6U5ob9uZIHGFQgaflxAs7CFe0bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687702;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bP8VbQzwHOyuFqZVBuXwGK8CodSsTcr+W6hXrmMZi1Q=;
	b=TlA6BJ+1G40n1GQHUGR+X4LPMccq2d44xIxqW1UCDE74B3VZ1bV7Z696BLEb24hrpBRO
	 QFHivxA6txIueoMnj2rIhyCnYnQ3hJ//smnYlAurTkON1/OCbpdRJAqCvyE3abhU2wxLH
	 +OkwkVpZlXIxcyQl+bd5q6NCTqBTVYRintev1/4cMiAqh/voHLWsSGE5v/hdX9cTw72OD
	 yVopWJjz2lfRjuZ4VbxG7hxu/UilNmwv//4RUQx8tNhdz/Fc3F/OuSC0Xn+KjUzExXM4U
	 11CIobhIP3zZ6lA/hiPt8slkoQq3xfsMOvwT0re+LPAYo41BHtO63AJVS78Au6vGGRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BOEkm1TO;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA7B6606A6B4;
	Thu, 31 Dec 2026 03:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA7B6606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BOEkm1TO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798687702; x=1830223702;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=bP8VbQzwHOyuFqZVBuXwGK8CodSsTcr+W6hXrmMZi1Q=;
  b=BOEkm1TOvNNnBcfVIzT8evJVYl0raryYypFA9737rurFKionH0BOJGJG
   OmQPzYxpu6tui3XQzlhw+A9Esj+Et02Hvn6F8RDo9G0BBAvyUCvGJENrP
   3qD0iBDnLew0HmlqxFjl0b+nTRWPvtXpDe4ZJL/+C9gKF9dsIskCXVhu3
   8/vKYLkEqj6r7lafTv2sWIL4T4bhosXAW7P7X0vTOsqHfF2u4dD6Um729
   bD/IPh3S11cvQlisR6gez711UbltxhPFeI3KEx7N9LCW1JdCjzuTUw+Q/
   oK32EuSH9gq3QQ7++HbRRHyxxM23gwm3q2aqa4PHSUSb2QwzoyOzz0KfY
   g==;
X-CSE-ConnectionGUID: LiHZIBm7QAiBeuh6hkcbbQ==
X-CSE-MsgGUID: ZbHI8bXXT/K2Vgwv0DZyHw==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7522529"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7522529"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 19:28:22 -0800
X-CSE-ConnectionGUID: kByiPS5zS3KA9Pz8aTjM6Q==
X-CSE-MsgGUID: sp134q7PRAyhaFFySWu22w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="21153160"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 19:28:21 -0800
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
Subject: [PATCH 8/8] perf/x86/intel/uncore: Fix use-after-free on type init failure
Date: Wed, 30 Dec 2026 20:16:34 -0700
Message-ID: <20261231031634.538052-9-zide.chen@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231031634.538052-1-zide.chen@intel.com>
References: <20261231031634.538052-1-zide.chen@intel.com>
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

In uncore_type_init(), type->pmus is assigned before all memory
allocations complete. If a subsequent allocation fails, the error path
frees pmus but leaves type->pmus pointing to freed memory, causing a
use-after-free and double-free when uncore_types_exit() cleans up.

Delay assigning type->pmus until all allocations have succeeded, so
that type->pmus remains NULL on error and cleanup never walks freed
PMU structures.

Fixes: 629eb703d3e4 ("perf/x86/intel/uncore: Fix memory leaks on allocation failures")
Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/events/intel/uncore.c b/arch/x86/events/intel/uncore.c
index 5449dbd1e308..588ff5896596 100644
--- a/arch/x86/events/intel/uncore.c
+++ b/arch/x86/events/intel/uncore.c
@@ -1037,7 +1037,6 @@ static int __init uncore_type_init(struct intel_uncore_type *type)
 			goto err;
 	}
 
-	type->pmus = pmus;
 	type->unconstrainted = (struct event_constraint)
 		__EVENT_CONSTRAINT(0, (1ULL << type->num_counters) - 1,
 				0, type->num_counters, 0, 0);
@@ -1062,6 +1061,7 @@ static int __init uncore_type_init(struct intel_uncore_type *type)
 		type->events_group = &attr_group->group;
 	}
 
+	type->pmus = pmus;
 	type->pmu_group = &uncore_pmu_attr_group;
 
 	if (type->set_mapping)
-- 
2.56.1

