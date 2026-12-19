Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797676354;
	b=KXI+Eeh7ecjFVySnxim3tFpMjFry7TW3WfjcoRZd/hUgvPQkQsShJm54dGZpUVCAf0Ta
	 dpAd1VzXjRHQNAmrHmG4wie6lxV79//fbBQ4Z8f1ch1UlpEYQDmdrNTcJJNXOYmQqsNSY
	 UcoJeKzfrg8S8KLifV06jlB5KlY2EUn2vuf25esgDLkvsgO32TsA6A5l75eH/ytRxdyQj
	 YXo8eUnTlVhcw2ly3jpQXK5HLLkvc9PUfySZP38QfPAf0am6PAN6pNoJMS4/cZ6TSZyZd
	 9cEkqgppEoTOxaRl43HkeQHs1+yFdUAazap6HqURfKOx8GKnSeTTxFdAzRCSKOYjekA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676354;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=Im9r9HTvRvP/3qGsLEsTUAiJBgmLRqZCNybxlW4VkJM=;
	b=zX2OU/gGtF4XojP6NsVPHUtWK8cTENXJl1vLdeTn7k7oPVLWvqgPiELt+Bh5tD8gip5C
	 CM7JybzbPcklzvCaNWsscNIXzesY2FG1MxTfSA7wWtHxgEnmLpLDYiGQzLlNBNA5/gBKR
	 tT5YiiJVpOcnmZtIJ0bWg3eeYI4H58E+5sYw4mB3OwiwGIJ+vmd2nujnaixjfOy0bq0dT
	 KaHx0RBOgZsZVqy0TgD0/V7Ia4SKtjCrMa+zEoPWqXU7anNs3/4OlADWEmA+VIr774Cl6
	 tlb8fH1BkPKMtDfA52aVsaulzAYG9f6AAPXaS0Gwbg69N951xCpZ3HYlutexyJ5av3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UKs2VhC/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3918606A32F;
	Sat, 19 Dec 2026 10:32:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UKs2VhC/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2A951F000D9;
	Sat, 19 Dec 2026 10:32:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797676354;
	bh=Im9r9HTvRvP/3qGsLEsTUAiJBgmLRqZCNybxlW4VkJM=;
	h=Date:From:To:Cc:Subject;
	b=UKs2VhC/igO4lO+3IDJtn7Uf3ekNNGvd11qhYXNepZwG6VYPxs9gfQvHN5pIA8X2g
	 ZqvEfOKprBGsl+AX7nFiiP1+KnXmApqKamIlE4SynSS6M7Sb2ZqJ9i3WMEM7St7Fj5
	 S/4tSP18xvzpc0zhJMcSsuwhExXqd2viiMEc3EfWvvrc4BNWlY2r45N5MJ6wAGzNe5
	 n3aALmn0CISv8k94Ucg2LiapFfyq10poSIa3G84KzGP4uMcDucr3AQBlenZMSYPW1q
	 tKeqwJoy/rrl21u8gDLAcuQhA582TyxiNhoJH/Ckc0wyvpAg8qHHtgM3lLN8Ujhs1U
	 83EDWAObTWb7w==
Date: Sat, 19 Dec 2026 11:32:28 +0100
From: Ingo Molnar <mingo@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Namhyung Kim <namhyung@kernel.org>,
	linux-perf-users@vger.kernel.org,
	Sean Christopherson <seanjc@google.com>
Subject: [GIT PULL] Performance events updates for v7.5
Message-ID: <ayZdPLfnzsOB_tVM@gmail.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Linus,

Please pull the latest perf/core Git tree from:

   git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git perf-core-2026-12-19

for you to fetch changes up to d3d51ef346fbc48a34b08a2e551a1fcb0bff7a52:

Performance events updates:

x86 PMU drivers:

 - Improve and fix x86 LBR sampling support, most of them related
   to BPF LBR snapshotting support. (Dapeng Mi)

 - Improve and fix the Intel uncore PMU driver: several functional
   bugs, counter clobbering and register truncation bugs across multiple
   server platforms are fixed. (Zide Chen)

 - Add Add Granite Rapids uncore CMS PMU support (Zide Chen)

Core:

 - Add PERF_EVENT_STATE_ON to fix filtered event enabled time,
   and add filtered event enabled time tests to 'perf test event-times'
   (Ian Rogers)

 - Convert perf_mux_hrtimer_restart() to use guard (Peter Zijlstra)

Misc fixes, updates and cleanups by Peter Zijlstra, Ingo Molnar,
Sandipan Das, Shrikanth Hegde, Thorsten Blum and Usama Arif.

 Thanks,

	Ingo

------------------>
Dapeng Mi (23):
      perf/x86: Disable LBR if x86_pmu.lbr_nr exceeds MAX_LBR_ENTRIES
      perf/x86/intel: Validate LBR XSAVE state before updating LBR stack
      perf/x86/intel: Limit branch snapshots to valid entries
      perf/x86: Add lbr_enabled to track LBR state
      perf/x86/amd: Avoid re-enabling PMU and LBR for BPF when disabled
      perf/x86/intel: Add helper to enable PMU without LBR
      perf/x86/intel: Avoid re-enabling PMU and LBR for BPF when disabled
      perf/x86/intel: Keep LBR frozen throughout PMI handling
      perf: Add counted-bounds tracking for perf_branch_stack
      perf/x86/intel: Allow LBR read helpers to operate on explicit stacks
      perf/x86/intel: Use a dedicated LBR stack for BPF snapshotting
      perf/x86/intel: Always snapshot live hardware LBR state for BPF
      perf/x86/intel: Account lbr_pebs_users for arch-PEBS events
      perf/x86/intel: Set PERF_EV_CAP_SIBLING for pure branch counter events
      perf/x86/intel: Account LBR user counts for pure branch counter events
      perf/x86/intel: Refresh LBR stack for non-PEBS LBR events when needed
      perf/x86/intel: Fix draining of un-overflowed PEBS buffer in PMI handler
      perf/x86/intel: Drain PEBS buffer for branch events with PEBS LBR users
      perf/x86/intel: Clear raw LBR counters in the LBR stack
      perf/x86/intel: Refresh LBR stack for LBR counter events in PMI handler
      perf/x86/intel: Pass LBR stack size into intel_pmu_store_lbr()
      perf/core: Don't mutate shared branch stack depth
      perf/x86/intel: Fix incorrect PERF_METRICS overflow bit clearing

Ian Rogers (2):
      perf/core: Add PERF_EVENT_STATE_ON to fix filtered event enabled time
      perf test: Add filtered event enabled time tests to event-times

Ingo Molnar (2):
      perf/core: Standardize 'struct perf_sample_data' variable names as 'sample'
      perf/core: Document __uninitialized uses for perf_sample_data as an optimization

Peter Zijlstra (3):
      perf/core: Remove superfluous argument from __perf_mux_hrtimer_init()
      perf/core: Convert perf_mux_hrtimer_restart() to use guard
      perf/x86: Mark perf_sample_data __uninitialized

Sandipan Das (1):
      perf/x86/amd/lbr: Limit branch snapshots to valid entries

Shrikanth Hegde (1):
      perf: Use cpumask_intersects where applicable

Thorsten Blum (1):
      perf/x86/intel/uncore: Use sysfs_emit() in uncore_event_show()

Usama Arif (1):
      perf/core: Don't zero perf_sample_data

Zide Chen (14):
      perf/x86/intel/uncore: Add Granite Rapids CMS PMU support
      perf/x86/intel/uncore: Fix PCU filter band mask calculation
      perf/x86/intel/uncore: Fix ICX UPI and M3UPI box control offset
      perf/x86/intel/uncore: Replace CTL_OFFS8 box flag with type flag
      perf/x86/intel/uncore: Fix DMR MMIO counter control stride
      perf/x86/intel/uncore: Drop spr_uncore_mmio_ops for generic MMIO
      perf/x86/intel/uncore: Fix SPR/EMR/GNR/SRF IMC and HBM event formats
      perf/x86/intel/uncore: Program upper dword in generic ops
      perf/x86/intel/uncore: Drop spr_uncore_pci_ops for generic PCI
      perf/x86/intel/uncore: Drop redundant SPR_UNCORE_PCI_COMMON_FORMAT()
      perf/x86/intel/uncore: Fix SKX/SNR/ICX PCI extended umask truncation
      perf/x86/intel/uncore: Program SNR PCIe3 upper filter before enable
      perf/x86/intel/uncore: Consolidate SKX, SNR and ICX PCI uncore ops
      perf/x86/intel/uncore: Fix DMR IMC threshold field


 arch/powerpc/perf/core-book3s.c          |  47 +-
 arch/x86/events/amd/brs.c                |   7 +-
 arch/x86/events/amd/core.c               |  27 +-
 arch/x86/events/amd/ibs.c                |   2 +-
 arch/x86/events/amd/lbr.c                |  48 +-
 arch/x86/events/core.c                   |  10 +-
 arch/x86/events/intel/core.c             | 233 +++++++--
 arch/x86/events/intel/ds.c               |  35 +-
 arch/x86/events/intel/knc.c              |   2 +-
 arch/x86/events/intel/lbr.c              | 169 +++---
 arch/x86/events/intel/p4.c               |   2 +-
 arch/x86/events/intel/uncore.c           |   3 +-
 arch/x86/events/intel/uncore.h           |  51 +-
 arch/x86/events/intel/uncore_discovery.c |  44 +-
 arch/x86/events/intel/uncore_discovery.h |  10 +-
 arch/x86/events/intel/uncore_snbep.c     | 304 +++++------
 arch/x86/events/perf_event.h             |  52 +-
 arch/x86/events/zhaoxin/core.c           |   2 +-
 arch/x86/include/asm/perf_event.h        |   1 +
 drivers/perf/arm_brbe.c                  |   5 +
 include/linux/perf_event.h               |  78 ++-
 kernel/events/core.c                     | 250 +++++----
 kernel/trace/bpf_trace.c                 |   6 +-
 tools/perf/tests/event-times.c           | 855 ++++++++++++++++++++++++++++++-
 tools/perf/util/affinity.c               | 102 ++--
 tools/perf/util/affinity.h               |   5 +-
 26 files changed, 1800 insertions(+), 550 deletions(-)
