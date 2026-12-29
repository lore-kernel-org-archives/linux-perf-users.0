Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.26.1.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543180;
	b=u9QrtvcVMSS6+9iWD33LBrESs8QrBXr4e2Fvb/Biq5l26UVdTWrpvmmWJKYTJn56YPWR
	 eNolfraz1DGj3Ey8QLhr/cWfJbA8lt4/2zFO0Zp/i+R8bOPMovY8JDIRbBitlejl9KTJb
	 VVG4rzf2KxN9qZ67jh1TEOF+HMKR8rwwwjAado4IGwljbMm09UQml0bc9Eq8nptZ/e27i
	 kJrMW5fiZ8HVSsXLyCJ2Kr8nP+rrcZnAXpz/RpH5krxLWN7u15BJA59es2RJ8QVwOFRcV
	 LqyogNkVVhnpT2pLa1GgGv623QIAgQKuWuB41Nw43VpigwGJWzqsdGuh6E5YTwiC4Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543180;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=3FjY5Pa3BW/M4faD8mCN2Ztrpnt852D7mktMvyKduaM=;
	b=thymXuzmvIsvpnk7x6ZYcCbSiqh1/p8n3gibXw/4DleAxqEAP4etAcZBAzgFUXXIEe5b
	 ra3iH0gEcIonpKeIgSiwGgNxe8psMHYdPXMOhv9CHPRbNbXzqX8JydlAJc4JPTP2gHZTm
	 n/A7sg5qjTvRfroJjglOaw6QesbvIrkBYJmGc4ILOLxJlgWElpW/LzLzC6pL5hEKMkDLe
	 NtVBaHctX9ZzS957o6V2n+QruUmA+8qUV25tqjIe6jcKgQTdtQbZ6sDyBcon1RLnDpzIE
	 tlqHjDg8ZYsSN/ENfz1Edxla3md60dSLetAzPCyHUkFtmv1TzRv+uWy5Y/RsdYCNvmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=NkyP+DyY;
	arc=none smtp.remote-ip=52.26.1.71
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.26.1.71])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A278606A31F;
	Tue, 29 Dec 2026 11:19:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A278606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=NkyP+DyY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798543179; x=1830079179;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=3FjY5Pa3BW/M4faD8mCN2Ztrpnt852D7mktMvyKduaM=;
  b=NkyP+DyYWKp90E3nZKKTYv/Hn1ceGg6wx3+KPj9w2yL5AG6qf4eaZAhS
   9rsokiaW0MxFa0ZI5ZSPGXh1wq3+O/gBMpO84UcuSNoKQTj3FzV7GZmZQ
   lb99yG0eXkC08S6okmYea/bNrKEMQ4/kPP28JDfazJVeQdytbfjvVrLSU
   q+QI2s1IsyYndiaktvXOw+RtAgT4cPJP6BlhUbQKeUkAOTVe4FpA8SxG8
   WPddCtVzsIE5q8PeAgwoS6WjwfrxUsWlIGnT3Yqxbo6NnBSzuOwihS3c3
   B23cy04N8ozS+rACHremhWbNhuj9OW+1bQYI1xtr3GTfgMb8XjvRbSBLb
   g==;
X-CSE-ConnectionGUID: 5kbMS+LvRTa9LAZdPv+Ucg==
X-CSE-MsgGUID: j3NcsS3URj6jkEvO0Yt/zQ==
X-IronPort-AV: E=Sophos;i="6.29,133,1794873600"; 
   d="scan'208";a="38415403"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 11:19:36 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:13182]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.2.79:2525] with esmtp (Farcaster)
 id 103828e5-f8df-42a9-9eec-54c9a3a0778f; Tue, 29 Dec 2026 11:19:36 +0000 (UTC)
X-Farcaster-Flow-ID: 103828e5-f8df-42a9-9eec-54c9a3a0778f
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Tue, 29 Dec 2026 11:19:36 +0000
Received: from dev-dsk-epetron-n-1c-c320696c.eu-west-1.amazon.com
 (172.19.87.150) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Tue, 29 Dec 2026
 11:19:32 +0000
From: Evangelos Petrongonas <epetron@amazon.de>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
CC: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose
	<suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, Will Deacon
	<will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Catalin Marinas
	<catalin.marinas@arm.com>, Peter Zijlstra <peterz@infradead.org>, Kan Liang
	<kan.liang@linux.intel.com>, Paolo Bonzini <pbonzini@redhat.com>, "Sean
 Christopherson" <seanjc@google.com>, Shuah Khan <shuah@kernel.org>,
	<kvmarm@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
	<kvm@vger.kernel.org>, <linux-perf-users@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <nh-open-source@amazon.com>, "Evangelos
 Petrongonas" <epetron@amazon.de>
Subject: [PATCH 0/6] KVM: arm64: PMU: Reuse the perf event across guest counter writes
Date: Tue, 29 Dec 2026 11:18:35 +0000
Message-ID: <20261229111841.1900768-1-epetron@amazon.de>
X-Mailer: git-send-email 2.50.1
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

A Linux guest with a sampling perf event writes the counter in every PMU
interrupt, and with a frequency-mode event it writes the counter and its
unchanged event type on every tick. We release the perf event behind the
counter and create a new one on each of these writes, which takes the
PMU's events_lock twice. With 180 vCPUs doing this at the same moment on
a 192-core machine in VHE mode, the PMU accesses of a tick take 110us to
330us instead of 10us.

Patch 4 keeps the event and only sets its period, as x86 and riscv do.
The rest follows from that. A counter write used to move the event to
the current vCPU thread, so patch 1 does that when the thread changes.
Patch 2, in drivers/perf, fixes a loss of counts when perf throttles an
event that KVM starts again, which a kept event runs into more easily.
Patch 3 moves code, and patches 5 and 6 extend the vpmu_counter_access
selftest.

Tested with kvm-unit-tests arm/pmu and the vpmu_counter_access selftest,
under QEMU and on a 192-core Neoverse V2 machine, in VHE, nVHE and
protected mode. The results are below the --- of patches 1, 2, 4 and 6.

This is based on mainline tree, as the selftest code
that patches 5 and 6 build on is not in a tagged release yet. It applies
on top of "KVM: arm64: Pile of fixes for the vPMU" [1], and patch 1 uses
kvm_pmu_invalidate_event_mask() from it. The sample period fixes in [2]
do not conflict: a counter is still its register plus the count of its
event. The partitioned PMU [3] avoids these events for VMs that opt in,
and other VMs stay on this path.

The series, with [1] applied below it, is also at:

https://git.infradead.org/users/vpetrog/linux.git/shortlog/refs/heads/kvm-arm64-pmu-reuse-v1

[1] https://lore.kernel.org/all/20261218084411.1798759-1-oupton@kernel.org/
[2] https://lore.kernel.org/all/20261211-pmu-overflow-period-v1-0-2e2438774a54@gmail.com/
[3] https://lore.kernel.org/all/20261211182238.2460233-1-coltonlewis@google.com/


Evangelos Petrongonas (6):
  KVM: arm64: PMU: Invalidate perf events when the vCPU thread changes
  perf: arm_pmu: Do not reprogram a running counter
  KVM: arm64: PMU: Factor out perf event attribute setup
  KVM: arm64: PMU: Reuse the perf event on counter and event type writes
  KVM: arm64: selftests: Test PMU counters across a vCPU thread change
  KVM: arm64: selftests: Test PMU counter restarts in
    vpmu_counter_access

 arch/arm64/kvm/arm.c                          |   4 +
 arch/arm64/kvm/pmu-emul.c                     | 142 +++++++++++++-----
 drivers/perf/arm_pmu.c                        |   4 +
 .../selftests/kvm/arm64/vpmu_counter_access.c | 135 ++++++++++++++++-
 4 files changed, 243 insertions(+), 42 deletions(-)


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
prerequisite-patch-id: adef96d7e2411f190c4905363f92da7afc0f8cfc
prerequisite-patch-id: 95606040b12619581d43a8c2b912ad08d8f2e285
prerequisite-patch-id: 97c031b813b62f81cab03f533666adb9d080b4bf
prerequisite-patch-id: 173577dfcd1b5fda60286fbd6b871889612705c4
prerequisite-patch-id: a692ee28f039cc6d643347ff2c46e0980c8285ba
prerequisite-patch-id: 7c951a9dcb805a4d45f74149bb2eeb53d0852ac0
prerequisite-patch-id: a24973c7b17e28f0b4cd878a6a249e7388e1e33b
prerequisite-patch-id: 6dc656bb390f523b3799ed9351084a3007ae8e11
prerequisite-patch-id: 0d8daabf5dd76ae6d3a47190798b7b3a3dfef19b
prerequisite-patch-id: c1025e9990861e59d5a0a3ba7f7d5756e4293b67
prerequisite-patch-id: b13faf473da046ce1c9587cce812f846ba20e242
-- 
2.53.0

