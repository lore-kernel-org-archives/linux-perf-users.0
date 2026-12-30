Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648385;
	b=R8ZYb5EaMKH0PzWByWj4f5wsdToJTIh+lOod5R7N2prjOqkYvViV23fEBVvprXtomNXE
	 fvGPF37tsXjBGwBjIoB90b3Fv6BQ414M8TX9GLKgjWI4SPkeB0RUUnPAkz+9WYn6aIOgM
	 19S2Y5cuJFubjbgP1Fn0Ih/WOnqNBL+yu9vj2TnybWdIBHObVemXCV5s3CE/eYhTDPZA0
	 c2xe4DFuRTO177hQ4k6dogXGaRGujbgMLwwVia9ANluAhpraqDlBY0mSKivQ2kz7JzJSs
	 8kOVAbqVKiSFTDllNrGYgUemmEPvW0Ow/lfLi9V5IRedlEEa1XJCP6qt3ktKkVbQLPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648385;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G9QnTDlJBd2fH/wZdtod6RPbiIgLvpCMBEVyhIw17l8=;
	b=UD/iLWH60vABAbGX8a69xbbsZPx2VRn6/Vjy0e6vLn329nuBaIF4WimERRXgwCHsH7NQ
	 EuaheOrP7fT7JOu5YVTUK3Vils86wzvQV6tB0LaZAfWL8nucjlMXV7X16NdtNyJHcVFpc
	 ovw1/0a7nX8HlAI+qXToGtRHl6cXjfgHj4C9SrRkDFK9lrpEvY5bOXFdZPvHq++pmh+FE
	 DQyqurpkPwKanvicTuXC7dVFpxDiEjesmZTL676uQ1lQwrBH9ATUOlCSkTHhP4C7uVyS6
	 WfsE3mA0OMzggKY6TU+PK2oWGWZQpWAuSP+V2ekuy9myiWUhP5iUBFqrsyBC1UjTQiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E47gzu0V;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AAD460A2601;
	Wed, 30 Dec 2026 16:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AAD460A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E47gzu0V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798648385; x=1830184385;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=G9QnTDlJBd2fH/wZdtod6RPbiIgLvpCMBEVyhIw17l8=;
  b=E47gzu0VR4Bc0LbocxDezia0jsWzxWoxYnRFZhjBZKV0jZ2SQEG+0Owh
   Z7ippeYINJTDFakDWllPY7XBrSG2MbeINcDyUG2Md2xZZ4f6NZVO3Eo/Q
   SO3s7L3JxjLOVBVT82n/ugpkFZ7bzPFUT4HMhdovawOuXvGvUE6MAsjso
   07sfvLGjh0Ei+dKYs7cyllr53qU+VvN7eeLAkw8YA9/t/NohegYHHdFUu
   puxwIBvsyED3JT1WuIOZ3eA38swnf3mD8SFS+eVO1J5wmwF2hX0UFRsXW
   jfqY3gkrBdACuhy90Q9hG07LE2K/3b4oRMukVFgELeTyK1Gs/ogID5Zfk
   w==;
X-CSE-ConnectionGUID: s0d6D0v7SL+NagIsELJf9Q==
X-CSE-MsgGUID: VhkG29IKSC+VPZCYF1oeRg==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7492678"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7492678"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:05 -0800
X-CSE-ConnectionGUID: S3WLYwYNT6iSz2QZ3V3ioA==
X-CSE-MsgGUID: 1ZUcuiq+RHqQmger0StQCA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20690421"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:04 -0800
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
Subject: [PATCH v2 10/23] perf/x86/intel/uncore: Fix DMR IMC fixed counter register offsets
Date: Wed, 30 Dec 2026 09:20:04 -0700
Message-ID: <20261230162017.511945-11-zide.chen@intel.com>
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

On Diamond Rapids, DMR_IMC_PMON_FIXED_CTR and DMR_IMC_PMON_FIXED_CTL were
inadvertently swapped. Relative to the box control register, the fixed
counter data register is at offset 0x10 and the control register is at
offset 0x18.

Swap the offsets to match the hardware layout so the fixed counter can
be properly configured and read.

Fixes: 6daf2c35b835 ("perf/x86/intel/uncore: Add IMH PMON support for Diamond Rapids")
Signed-off-by: Zide Chen <zide.chen@intel.com>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
 arch/x86/events/intel/uncore_snbep.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index 6941995ad473..4a29befb0783 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -483,8 +483,8 @@
 
 #define UNCORE_DMR_ITC				0x30
 
-#define DMR_IMC_PMON_FIXED_CTR			0x18
-#define DMR_IMC_PMON_FIXED_CTL			0x10
+#define DMR_IMC_PMON_FIXED_CTR			0x10
+#define DMR_IMC_PMON_FIXED_CTL			0x18
 
 DEFINE_UNCORE_FORMAT_ATTR(event, event, "config:0-7");
 DEFINE_UNCORE_FORMAT_ATTR(event2, event, "config:0-6");
-- 
2.56.1

