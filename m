Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016148;
	b=JlcaRD23ObxhxVx9w84tQGO1b/jFHRIWKDk6P0NHV9rJmXedfMQFbklVbXd7+5v44yS0
	 /r9k1k0Y1dJPvaxVC10IOH2AfUX1+oF+AkLIk3oRmc4t5/blo71cN3zQSdG6UjGrvhPTC
	 AjZgEHHAsykrgsEM8RwW5j7jqTPULSz5CSZ6ibxg8CAWRcEmXed9Pdn+9bYtp8x4IV/hX
	 wfLQXWmnnTM9M1D/IbewXElxh7usy1cQ2me9Z0BhcgHQwbSnMA7iAqOmHtlw+/nuvI3+V
	 ihWHecZcQ7I1OCfxqc/KVnkiNrV6qeC74uONRoxxkzWn8pfeZ/p/sjgve8iTroun84w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016148;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jrd6j9tsEP2Bqs9p9J5QNYlhIoA1CunSC2Ta8NXhSAo=;
	b=pqp1Y2r4t8G4Vl3Mwr8hrQX5LJxlj0C7+F6AjNu3ccTCXWpG7NvA8J/L30v3CdEE66UH
	 0x1aQ6abOzzi56ryvH0vZiWc7aX0Nvu0OcxcqGFgTIujdxhPbSRMj9uIqYuuAm1jbSD1h
	 h0/fUFWIZ/mlxAoj/J8IuOh8oHunK6cVQX81xxvnTbHc08eigu8egUMUAdNsrHcfsgCTx
	 6Formudrc4CWU9jzLVAsOWynLdIl1vB6YqWokMKnbPfWnI0JrLyDt+FGxcBcGeQxHTZNF
	 l77IXqqSva7LbmF6YBQPbJU2dk1Vw2hMiU7XONSW71zSPhb2HpEg+ekUB2y4lKBqC2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GQWJ/5O8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B9E6606A31D
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 19:09:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GQWJ/5O8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE49F1F01562;
	Fri, 11 Dec 2026 19:09:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797016147;
	bh=jrd6j9tsEP2Bqs9p9J5QNYlhIoA1CunSC2Ta8NXhSAo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GQWJ/5O8wuiV0EtLa62++7Y8S/U3AZDqDwAoMOcCpHFuzYQQ8ktfW1PDqJtfYZf4t
	 EDZ/HTumych2IWmg/yi2AEf8m6B/GJTdhCyHLupwytrxK0VJRLMt++or+w4dFHGnH4
	 NZ0SdA9e72/AGyGNzhljHDcC/Yz4zF/RZRQ2xQakkNdw00K6qPVTtkFI7O1vuC7vQG
	 ypyjTOsxe5yytFw+dtWHGYI/4qq6AVgJFOpVmCc93EDn0aRsraNX606yG1S/5qmkYr
	 pcxkruoTZiJgKIgUybe24UnqnUg/GYoBxMIVIf/dwoAuim5zK0Qd+Ua1LoxczV5rnR
	 L9+fSj/EhWXDA==
Message-ID: <sashiko-outbox-264373@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 00/31] ARM64 PMU Partitioning
Reply-To: sashiko-reviews@lists.linux.dev
To: "Colton Lewis" <coltonlewis@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
References: <20261211182238.2460233-1-coltonlewis@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 19:09:05 +0000

Sashiko has finished reviewing this 31-patch series:

- Patches 2, 4-6, 8-10, 28, and 30: no issues found.
- Patch 1 ("arm64: cpufeature: Add cpucap for HPMN0"): 1 potential issue
  (1 Low)
- Patch 3 ("KVM: arm64: Reorganize PMU functions"): 1 potential issue (1
  Low)
- Patch 7 ("perf: arm_pmuv3: Move counter allocation mask to per..."): 1
  potential issue (1 Medium)
- Patch 11 ("KVM: arm64: Add initial scaffolding for Partitioned PMU"):
  2 potential issues (2 Low)
- Patch 12 ("KVM: arm64: Set up FGT for Partitioned PMU"): 5 potential
  issues (1 Medium, 4 Low)
- Patch 13 ("KVM: arm64: Add Partitioned PMU register trap handlers"): 4
  potential issues (4 Low)
- Patch 14 ("KVM: arm64: Set up MDCR_EL2 to handle a Partitioned PMU"):
  5 potential issues (3 Medium, 2 Low)
- Patch 15 ("KVM: arm64: Context swap Partitioned PMU guest regis..."):
  1 potential issue (1 Medium)
- Patch 16 ("KVM: arm64: Enforce PMU event filter at vcpu_load()"): 3
  potential issues (1 Medium, 2 Low)
- Patch 17 ("perf: Add perf_pmu_resched_update()"): 2 potential issues
  (1 Medium, 1 Low)
- Patch 18 ("perf/core: Prioritize kernel-owned pinned events whe..."):
  1 potential issue (1 Low)
- Patch 19 ("KVM: arm64: Allow kvm_vcpu_pmu_resync_el0() to resyn..."):
  3 potential issues (2 Medium, 1 Low)
- Patch 20 ("KVM: arm64: Apply dynamic guest counter reservations"): 1
  potential issue (1 Medium)
- Patch 21 ("KVM: arm64: Implement lazy PMU context swaps"): 3 potential
  issues (2 Medium, 1 Low)
- Patch 22 ("perf: arm_pmuv3: Handle IRQs for Partitioned PMU gue..."):
  3 potential issues (1 Medium, 2 Low)
- Patch 23 ("KVM: arm64: Detect overflows for the Partitioned PMU"): 4
  potential issues (3 Medium, 1 Low)
- Patch 24 ("KVM: arm64: Multiplex PMCR_EL0.E and MDCR_EL2.HPME f..."):
  1 potential issue (1 Low)
- Patch 25 ("KVM: arm64: Emulate mismatched LP and HLP overflow w..."):
  4 potential issues (1 Medium, 3 Low)
- Patch 26 ("KVM: arm64: Emulate trapped PMSWINC_EL0 writes for P..."):
  2 potential issues (2 Low)
- Patch 27 ("KVM: arm64: Forward FGT traps for PMXEVTYPER_EL0 and..."):
  2 potential issues (2 Low)
- Patch 29 ("KVM: arm64: Add vCPU device attr to partition the PMU"): 4
  potential issues (3 Medium, 1 Low)
- Patch 31 ("KVM: arm64: selftests: Add test case for Partitioned..."):
  5 potential issues (1 Medium, 4 Low)

Detailed reviews have been sent as separate replies to patches 1, 3, 7,
11-27, 29, and 31.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211182238.2460=
233-1-coltonlewis@google.com
