Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885260;
	b=mLKQGL4aYDdHhPYkMQGMcTHhHUdxo1gau88uiK4ZL5U7Q0pt1svvtV8PIIajuR0gBlS9
	 3aJs9TkUK7fpMVSlvkmTF9LAFyipxEK2KN5SaobQF4diTKb346cayR7wl4b5jkkFr8epl
	 BrzXqpu2zOJCKjYWbCMFGXnoZI1QX75xU2TU0ZtDvjKGkWb6BxjIKmxlCqYmEXrCs/vco
	 uQaK8ams8nHAPdmzRbu58A7SddkHug8KDlhjiCyu5X7bIRXKiwVpvgUjlxviIkoNetC4C
	 gQ98J7qY9ESo8SwsXQiTCiPQPXNXAfB1OU8E2IQ0D1VBu8OHXFxahnVk1EcvfhgYysg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885260;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Content-Type:Mime-Version:Subject:
	 From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=w9Xi/foq49GlAZitYEMUFFxfZz/mHg7QhQuNlDnUp3k=;
	b=btaLk1X3JPCaAc6bkF4XLdLWksAIxwp0TWS1zEVgF4AaMQW1zAylFyOlY4/hcWvCU9/Y
	 +uDdbvfwddPu9Y3QAckt5tGUm+h9fLxG/da1FoEQRKodLgoR+hM2r1zuF0IUM30iwV3Ce
	 KxidlMgYIFxebqoTBEeDwo53BPGUeZonaDpM5X4SgE2tLn2QJ+dtGHi/KFOzR/oEnso+j
	 /pIHRVT7oZSWLbnMrh2lvVLzk9DgumNuW3adbx+QTOFQjSvF+YpQTsyv6zupnfJ45+4Ov
	 osd8pLgzW6zXSjMA0/qzrS0Xb7MHR4zUbcB+5ghBmFCxDB4WObVzLBtJbzn/QmV9+KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=a2k9+fgf;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2F77606A31A;
	Thu, 10 Dec 2026 06:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2F77606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=a2k9+fgf
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA5Kqi1073112;
	Thu, 10 Dec 2026 06:47:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=w9Xi/f
	oq49GlAZitYEMUFFxfZz/mHg7QhQuNlDnUp3k=; b=a2k9+fgf1Qx8017bsoCsAC
	C5QiuJAIb2EE4xGhbW9ZVtS6eN2idOgE7RCPQ91Bu1CPlcP3SXzEo42XH5N9ONlj
	vHpQQxmPiuCNk6eAb4NZYVSc+HV6VG2WK/8hFNLX4Q3V/KFws1LgbwJK4WjleU+0
	gqkxfrqJ+SlDJuo7KSAcVp/Lfy0pFuFg1yJY5HO7Umt3GUXwL6wmC9/1FChkfBBk
	CcWg9zXXKoUiVdLbmCQMFyCkr1TJqN5I5uvfTHx7E3Ln+6s/bGarwVeMpMtlPfzD
	pKZqCTMZ8YKzeE9FMecvC526Y3xBBmPJChf1sZkD7lmdxRFQs63bzMy+uUk7XzeQ
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43g06v-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 06:47:24 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA23lOQ1052784;
	Thu, 10 Dec 2026 06:47:23 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j6cpqs-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 06:47:23 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BA6lNNx58786108
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 06:47:23 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D9E7C5805B;
	Thu, 10 Dec 2026 06:47:22 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6EB5658059;
	Thu, 10 Dec 2026 06:47:18 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.215.60])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Thu, 10 Dec 2026 06:47:18 +0000 (GMT)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.300.41.1.7\))
Subject: Re: [PATCH v4 00/16] perf sysinfo: Add subcommand to probe and
 summarize PMU capabilities
From: Athira Rajeev <atrajeev@linux.ibm.com>
In-Reply-To: <20261207043534.1163844-1-irogers@google.com>
Date: Thu, 10 Dec 2026 12:15:32 +0530
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
        Arnaldo Carvalho de Melo <acme@kernel.org>,
        Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <A27236E5-EBF9-403A-B2C1-8BEAE51BA36D@linux.ibm.com>
References: <20261207043534.1163844-1-irogers@google.com>
To: Ian Rogers <irogers@google.com>
X-Mailer: Apple Mail (2.3864.300.41.1.7)
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyNSBTYWx0ZWRfX6RQj4rqulj3O
 e3sFB1PTi1RUtnjfIbfUIzSiVwKDgdqLXptaFH60mcAM7Ue/yBjkqiG6FsG2ORDn3ob4S34O1Wc
 EYaIc9GCiVJTPfPijH8xnqHNIeuda44Yry7LimvKb6j2UmE3IuSRA+9zFjCqWp2lA8YsRhG3ZWe
 QNIDKLs9AG6GqHKQMeplQbED03PWkHzOoV8fXqQg1maoli8h9JqtW3aH7HWw+NvtWpFugDvti+/
 6cTEQj6du6sJD4/n/u9Rf+HsjsTfV9N/FKbVIF2bnQQup0g0NWnE9Bxxjl9E/QRKhUQNl3WHdES
 IK6pUlXp6FToDqWvb/DfkDMoF2F4p8rILS0krcP7qZDNc4hmTlNe/I++KVWFCbyn+9M4ynEtynx
 W6nMMnlUZa08Pe4Otrvyp33Z3gKUWQvVACDBidAFXhRA26N7KvygMIufq6zKYdE8J7D32mR8JUN
 cezO6GgR/lAE1hCRv4g==
X-Proofpoint-GUID: 6kDHjHUivObdppMrGGmU1dDI0-an1zWb
X-Proofpoint-ORIG-GUID: Zr9YKi1yvPDUUJljUe4Mk5d_lO8lKcX3
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1a4afc cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=1XWaLZrsAAAA:8 a=Uq_tf1ho8XZdxJzWljMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyNSBTYWx0ZWRfX6QIT+Gx2C1Yw
 Xu1gQZljUEHX3ovbO/XU4+ebjtQg15bfrWha/CmuzC2Rf/Er8beZDSzO1DeVjhFHHTboCRCRQZp
 tqKOhT6cbPRhaH1XdYAWt3VE4M9LCnk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100025



> On 7 Dec 2026, at 10:05=E2=80=AFAM, Ian Rogers <irogers@google.com> =
wrote:
>=20
> This series adds the 'perf sysinfo' subcommand to probe and summarize
> the PMU capabilities of a system, or of the system a perf.data file =
was
> recorded on.
>=20
> It depends on, and applies on top of, the v4 series "perf: Per-env =
PMUs,
> metric event sharing, and recorded event metrics".
>=20
> Prior versions:
>  v3:     =
https://lore.kernel.org/all/20261120222615.2291168-1-irogers@google.com/
>  v2:     =
https://lore.kernel.org/all/20261113195601.2872738-1-irogers@google.com/
>  v1:     =
https://lore.kernel.org/all/20261103234502.1008382-1-irogers@google.com/
>  v2 RFC: =
https://lore.kernel.org/linux-perf-users/20261017185442.2137623-1-irogers@=
google.com/

Hi Ian

Thanks for this addition in perf which summarizes the PMU capabilities.

I was checking to try this out. As you mentioned below, I am =
understanding there is a dependency on : "perf: Per-env PMUs, metric =
event sharing, and recorded event metrics=E2=80=9D patchset. So I tried =
to pick that first : 20261209035943.18788-1-irogers@google.com
=
https://lore.kernel.org/linux-perf-users/20261209035943.18788-1-irogers@go=
ogle.com/ [ Earlier was a 32 bit patchset, which is now 16 ? ].

But looks that is not enough. =E2=80=9Cperf sysinfo=E2=80=9D series =
doesn=E2=80=99t apply.=20
Am I missing more here Ian ?

Thanks
Athira

>=20
> Determining what performance monitoring hardware, driver capabilities,
> and event/metric support are available on a system currently requires
> piecing together sysfs files under /sys/bus/event_source/devices/,
> perf list output, and trial-and-error perf_event_open() calls. Across
> architectures and SoCs, support varies widely: an advanced system
> provides core PMUs with zero-skid precise event sampling
> (PEBS/IBS/SPE), hardware branch stack recording (LBR/BRBE),
> user-space counter reading (rdpmc), memory profiling (DATA_SRC),
> hardware AUX trace PMUs, memory and PCIe/IO interconnect bandwidth
> PMUs, and multi-level pipeline metric drill-down hierarchies, whereas
> a minimal system may only offer software timer sampling.
>=20
>   - Patch 1 adds perf_pmu__num_duplicates() to count numbered uncore
>     PMU instances.
>   - Patch 2 exports perf_pmu__mem_events_init_pmu(),
>     perf_pmu__has_mem_events(), and perf_pmu__mem_events_name() for
>     per-PMU memory profiling events.
>   - Patches 3-13 add struct perf_pmu::probed and perf_pmu__probe(),
>     split into individual capability probes:
>     - Patch 3: Basic event opening, counting, interrupt sampling, and
>       branch stack sampling (PERF_SAMPLE_BRANCH_STACK).
>     - Patch 4: Supported perf_event_sample_format flags (sample_type).
>     - Patch 5: Supported precise_ip levels (:p, :pp, :ppp).
>     - Patch 6: Privilege and execution-mode exclusion modifiers
>       (exclude_user, exclude_kernel, exclude_hv, exclude_idle,
>       exclude_host, exclude_guest).
>     - Patch 7: Execution and AUX area features (leader_sampling,
>       sw_grouping, auto-counter reload, aux_output, aux_pause,
>       aux_sample, inherit, sample_freq, write_backward, callchain,
>       data_src, weight, pinned, exclusive, format_lost, cgroup).
>     - Patch 8: Event group size limits (max events counted
>       simultaneously without multiplexing, for both all core counters
>       and general-purpose counters only). The number of events =
accepted
>       by perf_event_open() isn't reported as PMUs may accept groups =
that
>       can never be scheduled.
>     - Patch 9: User and interrupt sample register bitmasks
>       (general-purpose and SIMD vector/predicate registers).
>     - Patch 10: Interrupt registers that can only be sampled with
>       precise sampling, such as x86 XMM registers captured by PEBS.
>     - Patch 11: Memory profiling events (ldlat-loads, ldlat-stores,
>       load-store) and supported memory sample formats.
>     - Patch 12: User-space perf_event_mmap_page capabilities
>       (cap_user_rdpmc, cap_user_time*, pmc_width, and live rdpmc
>       verification).
>     - Patch 13: Empirically measured branch instruction skid across
>       precise_ip levels 0..3 using a noinline nop-runway loop.
>   - Patch 14 adds the 'perf sysinfo' subcommand. By default,
>     'perf sysinfo' outputs a colorized system capability summary,
>     pipeline metric drill-down hierarchy (via <metric>_group chains),
>     overall system rating (Advanced, Standard, Basic, Minimal), and =
any
>     missing baseline features. Passing '-p'/'--pmus' (or a PMU glob
>     filter, '-v'/'--verbose', '-a'/'--all', or '-j'/'--json') displays
>     detailed per-PMU static and probed attributes.
>   - Patch 15 adds the 'perf-sysinfo' man page documentation.
>   - Patch 16 adds the 'perf sysinfo' shell test.
>=20
> Changes since v3
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> - Rebased onto v4 of "perf: Per-env PMUs, metric event sharing, and
>  recorded event metrics".
> - Patch 1: drop duplicate perf_pmus__scan_skip_duplicates() export now
>  provided by Part 1 Patch 25.
> - Patch 3 (and caller update in Patch 8): return the opened disabled =
fd
>  from try_open_attr_variants() when probing PERF_TYPE_TRACEPOINT so it
>  is used directly as keepalive_fd, avoiding closing it first (which
>  triggered an extra tracepoint_synchronize_unregister() RCU grace
>  period and freed/reallocated per-CPU tracepoint buffers) and avoiding
>  a redundant perf_event_open() call (Sashiko).
> - Patch 14: reuse perf_env__metrics_table() from Part 1; 'perf sysinfo
>  -i' now displays recorded PMU format definitions from
>  HEADER_PMU_FORMATS.
> - Addressed v4 Sashiko review feedback:
>  - Patch 3: size probe affinity cpumasks dynamically (>1024 CPUs) and
>    drop unused util/sample.h include.
>  - Patch 4: split core/gated sample_type bulk masks with bisection to
>    avoid kprobe/uprobe RCU stalls, gate DATA_SRC/WEIGHT* on per-PMU
>    perf_pmu__has_mem_events() (avoiding cumulative shared e->supported
>    false positives) and skip PERF_SAMPLE_AUX (probed with an AUX =
leader
>    in Patch 7), and preserve branch_sample_type across
>    PERF_SAMPLE_IP | PERF_SAMPLE_BRANCH_STACK retries.
>  - Patches 5, 13: document and scope the AMD IBS swfilt (config2 =3D =
1)
>    retry via pmu_needs_amd_ibs_swfilt() so non-AMD PMUs do not mutate
>    attr.config2; count empirical skid =3D=3D 0 in exact_samples across
>    x86_64, arm64, and riscv.
>  - Patch 7: check format->loaded and non-empty bits in
>    probe_format_pack(), restore f_attr.size across AUX follower opens,
>    set PERF_SAMPLE_AUX on can_aux_sample success, and strip leftover
>    conflict comments from commit message.
>  - Patch 8: list fixed-counter ref-cycles before GP events in
>    core_events[], copy gp_attrs[0] template for subsequent GP probes,
>    skip failing candidates during both the initial and wrap-around
>    passes in probe_group_limits(), and fall back to unpinned/CPU-wide
>    leader open when the probe thread cannot run on pmu_cpu.
>  - Patches 9-10: drive per-PMU SIMD class probing from static
>    architecture candidates (perf_simd_reg_class_probe_candidates() and
>    perf_simd_reg_class_probe_bitmap_qwords()), record per-PMU register
>    counts, and copy perf_event_attr locally in probe_regs_open() to
>    guard against kernel -E2BIG attr.size writeback.
>  - Patch 12: initialize rdpmc_sysfs to -1 before early probe exit,
>    check sysfs rdpmc existence via access(..., F_OK) so root-only 0600
>    x86 rdpmc files are still detected by non-root users, preserve
>    rdpmc_available across open/mmap failures, synchronize
>    perf_event_mmap_page reads with pc->lock seqlock and rmb(), and
>    restrict perf_mmap__read_self() to self-monitoring opens.
>  - Patches 14-15: share json_escape_fprintf() via util/strbuf.{h,c},
>    check perf_session__process_events() errors and drain pipe-mode
>    PERF_RECORD_HEADER_TRACING_DATA payloads via
>    process_tracing_data_skip(), guard empty/unloaded format bitmaps in
>    print_format_cb(), use token-based group merging in
>    collect_summary_metric_cb(), filter out the synthetic placeholder
>    cpu PMU (without relying on HEADER_NRCPUS) and unchecked offline
>    memory profiling events in print_system_summary(), and fix list
>    formatting, -a/--all mention, summary omission for globs/-j, and
>    zero-skid ratio in perf-sysinfo(1).
>=20
> Changes since v2
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> - Rebased onto the latest perf-tools-next and v3 of "perf: Per-env =
PMUs,
>  metric event sharing, and recorded event metrics".
> - Patch 14: look up recorded event PMUs directly in pmu->pmus via
>  perf_pmus__find_by_attr() in evsel_matches_pmu() when evsel->pmu is
>  unset or belongs to another perf_pmus, so RecordedEvents works for
>  perf.data files lacking PMU header features.
> - Patch 16: mark sysinfo.sh as (exclusive) so live PMU probing doesn't
>  contend with concurrent 'perf stat' tests during parallel 'perf test'
>  runs.
>=20
> Changes since v1
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> - Split from the v1 series into this series, which depends on the
>  "perf: Per-env PMUs, metric event sharing, and recorded event
>  metrics" series.
> - Patch 1's perf_pmu__num_duplicates() reports a duplicate count of 1
>  for core PMUs, as core PMUs are no longer skipped as duplicates.
> - Rebased onto perf-tools-next and addressed v1 Sashiko review =
feedback.
>=20
> Changes since v2 RFC
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> - Split the two perf_pmu__probe() commits into 10 per-capability =
commits
>  (Patches 3-13) and moved the 'perf sysinfo' commits to the end of the
>  series (Patches 14-16).
> - The per-perf_env PMU support used by 'perf sysinfo -i' is in the
>  series this one depends on.
>=20
> Example outputs
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>=20
> Example default 'perf sysinfo' output on an Intel AlderLake hybrid =
system:
>=20
>  $ perf sysinfo
>  Summary:
>    Core PMUs (2, hybrid): cpu_atom, cpu_core
>    Core features:
>      Interrupt-based sampling: supported
>      Precise event sampling: supported (max_precise: 3 [3 - SAMPLE_IP =
must have 0 skid, or uses randomization])
>      Branch stack sampling (LBR/BRBE): supported (depth: 32 branches)
>      User-space counter reading (rdpmc): supported
>      Leader sampling: supported
>      Memory profiling events (DATA_SRC): supported
>      Hardware AUX trace PMUs: intel_bts, intel_pt
>    Bus & uncore monitoring:
>      Memory bandwidth PMUs: uncore_imc, uncore_imc_free_running
>      PCIe / IO interconnect bandwidth PMUs: uncore_arb
>    Events & metrics:
>      Available events: 3161 total (120 sysfs, 3041 json) across 28 =
PMUs
>      Available metrics: 438 metrics in 192 groups (advanced)
>      Metric drill-down levels (6): L1 (TopdownL1: 7 metrics), L2 =
(TopdownL2: 14 metrics), L3 (TopdownL3: 44 metrics), L4 (TopdownL4: 45 =
metrics), L5 (TopdownL5: 15 metrics), L6 (TopdownL6: 9 metrics)
>    System rating: Advanced (core PMU with precise sampling, branch =
stack (LBR), user rdpmc, bus PMUs, and metric drill-down)
>=20
> Example filtered per-PMU output:
>=20
>  $ perf sysinfo cpu_core
>  cpu_core (type: 4 [PERF_TYPE_RAW], core):
>    CPUs: 0-15 (16 CPUs)
>    Capabilities: branches=3D32, max_precise=3D3, =
pmu_name=3Dalderlake_hybrid
>    Formats: event (config:0-7), pc (config:19), edge (config:18), =
offcore_rsp (config1:0-63), ldlat (config1:0-15), inv (config:23), umask =
(config:8-15), frontend (config1:0-23), cmask (config:24-31)
>    Events: 1563 total (20 sysfs, 1543 json)
>    Memory events: ldlat-loads =
({cpu_core/mem-loads-aux/,cpu_core/mem-loads,ldlat=3D30/}:P), =
ldlat-stores (cpu_core/mem-stores/P)
>    Probed capabilities (event: cpu_core/cycles/):
>      Modes: counting, sampling, branch_stack
>      Precise sampling: :p (1 - SAMPLE_IP must have constant skid), :pp =
(2 - SAMPLE_IP requested to have 0 skid), :ppp (3 - SAMPLE_IP must have =
0 skid, or uses randomization) (max_precise: 3)
>      Measured branch skid (instructions from branch):
>        level 0 (no :p): min 105, max 174, avg 156.8 (0/32 exact_ip)
>        level 1 (:p)   : min 1, max 1, avg 1.0 (0/31 exact_ip)
>        level 2 (:pp)  : min 0, max 0, avg 0.0 (31/31 exact_ip)
>        level 3 (:ppp) : min 0, max 0, avg 0.0 (32/32 exact_ip)
>      Sample types: ip, tid, time, addr, read, callchain, id, cpu, =
period, stream_id, raw, branch_stack, regs_user, stack_user, weight, =
data_src, identifier, transaction, regs_intr, cgroup, data_page_size, =
code_page_size, weight_struct
>      User registers: AX, BX, CX, DX, SI, DI, BP, SP, IP, FLAGS, CS, =
SS, R8, R9, R10, R11, R12, R13, R14, R15
>      Intr registers: AX, BX, CX, DX, SI, DI, BP, SP, IP, FLAGS, CS, =
SS, R8, R9, R10, R11, R12, R13, R14, R15
>      Intr registers (precise sampling only): XMM0, XMM1, XMM2, XMM3, =
XMM4, XMM5, XMM6, XMM7, XMM8, XMM9, XMM10, XMM11, XMM12, XMM13, XMM14, =
XMM15
>      Memory events (probed): ldlat-loads, ldlat-stores (sample types: =
addr, weight, data_src, transaction, data_page_size, weight_struct)
>      Exclusion modifiers: exclude_user, exclude_kernel, exclude_hv, =
exclude_idle, exclude_host, exclude_guest
>      Features: leader_sampling, sw_grouping, inherit, sample_freq, =
write_backward, callchain, data_src, weight, pinned, exclusive, =
format_lost, user_rdpmc, user_time, user_time_zero
>      User space counter reading (rdpmc): available, enabled, working =
(width: 48 bits)
>      Max event group size: 10
>      Max GP event group size: 8
>=20
> Example output on a Raspberry Pi 5 (ARM Cortex-A76):
>=20
>  $ sudo perf sysinfo armv8_cortex_a76
>  armv8_cortex_a76 (type: 9 [dynamic], core):
>    CPUs: 0-3 (4 CPUs)
>    Capabilities: slots=3D0x00000000, threshold_max=3D0x00000000, =
bus_slots=3D0x00000000, bus_width=3D0x00000000
>    Formats: threshold_count (config1:2), event (config:0-15), long =
(config1:0), rdpmc (config1:1), threshold (config1:5-16), =
threshold_compare (config1:3-4)
>    Events: 1336 total (40 sysfs, 1296 json)
>    Probed capabilities (event: armv8_cortex_a76/cycles/):
>      Modes: counting, sampling
>      Precise sampling: not supported (0 - SAMPLE_IP can have arbitrary =
skid)
>      Measured branch skid (instructions from branch):
>        level 0 (no :p): min 340, max 352, avg 346.2 (0/31 exact_ip)
>      Sample types: ip, tid, time, addr, read, callchain, id, cpu, =
period, stream_id, raw, regs_user, stack_user, weight, data_src, =
identifier, transaction, regs_intr, phys_addr, aux, cgroup, =
data_page_size, code_page_size, weight_struct
>      User registers: x0, x1, x2, x3, x4, x5, x6, x7, x8, x9, x10, x11, =
x12, x13, x14, x15, x16, x17, x18, x19, x20, x21, x22, x23, x24, x25, =
x26, x27, x28, x29, lr, sp, pc
>      Intr registers: x0, x1, x2, x3, x4, x5, x6, x7, x8, x9, x10, x11, =
x12, x13, x14, x15, x16, x17, x18, x19, x20, x21, x22, x23, x24, x25, =
x26, x27, x28, x29, lr, sp, pc
>      Exclusion modifiers: exclude_user, exclude_kernel, exclude_hv, =
exclude_host, exclude_guest
>      Features: leader_sampling, sw_grouping, inherit, sample_freq, =
write_backward, callchain, data_src, weight, pinned, exclusive, =
format_lost, user_time, user_time_zero, user_time_short
>      User space counter reading (rdpmc): available, disabled (sysfs: =
0) (width: 32 bits)
>      Max event group size: 7
>      Max GP event group size: 6
>=20
>  $ sudo perf sysinfo
>  Summary:
>    Core PMUs (1): armv8_cortex_a76
>    Core features:
>      Interrupt-based sampling: supported
>      Precise event sampling: missing (0 - SAMPLE_IP can have arbitrary =
skid)
>      Branch stack sampling (LBR/BRBE): missing
>      User-space counter reading (rdpmc): missing/disabled
>      Leader sampling: supported
>      Memory profiling events (DATA_SRC): missing
>      Hardware AUX trace PMUs: missing
>    Bus & uncore monitoring:
>      Memory bandwidth PMUs: missing
>      PCIe / IO interconnect bandwidth PMUs: missing
>    Events & metrics:
>      Available events: 3695 total (2371 sysfs, 1324 json) across 11 =
PMUs
>      Available metrics: 21 metrics in 5 groups (minimal)
>      Metric drill-down levels: none (flat metrics only)
>    System rating: Basic (core PMU with basic counting/sampling only; =
missing advanced features)
>    Missing baseline features: PCIe/IO interconnect bandwidth PMUs, =
hardware AUX trace PMU, hardware branch stack sampling (LBR/BRBE), =
memory bus bandwidth PMUs, memory load/store profiling events, =
multi-level pipeline drill-down metrics (<metric>_group), precise event =
sampling (PEBS/IBS/SPE), user-space counter reading (rdpmc)
>=20
> This patch series was generated with the assistance of antigravity and
> Gemini 4.0.
>=20
> Ian Rogers (16):
>  perf pmus: Add perf_pmu__num_duplicates() helper
>  perf mem-events: Expose PMU init, check, and name formatting helpers
>  perf pmu: Add perf_pmu__probe() for basic open, counting, and =
sampling
>  perf pmu: Probe supported sample_type flags
>  perf pmu: Probe precise_ip levels
>  perf pmu: Probe privilege exclusion modifiers
>  perf pmu: Probe execution and AUX area features
>  perf pmu: Probe event group size limits
>  perf pmu: Probe user and interrupt sample register masks
>  perf pmu: Probe interrupt registers that require precise sampling
>  perf pmu: Probe memory profiling events and sample formats
>  perf pmu: Probe user-space mmap capabilities
>  perf pmu: Probe branch instruction skid
>  perf sysinfo: Add sysinfo subcommand
>  perf docs: Add perf-sysinfo man page
>  perf test: Add perf sysinfo shell test
>=20
> tools/perf/Build                              |    1 +
> tools/perf/Documentation/perf-sysinfo.txt     |  116 +
> tools/perf/Documentation/perf.txt             |    2 +-
> tools/perf/builtin-help.c                     |    3 +-
> tools/perf/builtin-list.c                     |   92 +-
> tools/perf/builtin-sysinfo.c                  | 2077 ++++++++++++++
> tools/perf/builtin.h                          |    1 +
> tools/perf/perf.c                             |    1 +
> tools/perf/tests/shell/sysinfo.sh             |   88 +
> tools/perf/util/mem-events.c                  |   28 +-
> tools/perf/util/mem-events.h                  |   31 +
> .../perf/util/perf-regs-arch/perf_regs_x86.c  |   50 +
> tools/perf/util/perf_regs.c                   |   44 +
> tools/perf/util/perf_regs.h                   |    9 +
> tools/perf/util/pmu.c                         | 2418 +++++++++++++++++
> tools/perf/util/pmu.h                         |  217 +-
> tools/perf/util/pmus.c                        |   24 +
> tools/perf/util/pmus.h                        |   10 +
> tools/perf/util/strbuf.c                      |   76 +
> tools/perf/util/strbuf.h                      |    2 +
> 20 files changed, 5207 insertions(+), 83 deletions(-)
> create mode 100644 tools/perf/Documentation/perf-sysinfo.txt
> create mode 100644 tools/perf/builtin-sysinfo.c
> create mode 100755 tools/perf/tests/shell/sysinfo.sh
>=20
>=20
> base-commit: 0c5b14dd4501568d92fe5b61402f2f4b7089f35c
> prerequisite-patch-id: acc4e1da262cddf12ae8d1c74892fcebe33dc93f
> prerequisite-patch-id: 9aa17384a6f27c0df5a4a3bb05151ac511cfbce8
> prerequisite-patch-id: fa99754455a4f9e681661837fb6d6835b7d425c5
> prerequisite-patch-id: 492d797b54751da228948fac5f40f663f5ea3c62
> prerequisite-patch-id: fe1899b8ebae8cec0c77c5369f4a5299f47dc3b0
> prerequisite-patch-id: e927f9a81d5967c994d8766cfa1f4031f530b33a
> prerequisite-patch-id: ef1abbc7686bcb7785a16a90f1154260973c5f5e
> prerequisite-patch-id: 24f64aa51ad4b7451e08f5d66aafbcf1c47d54bb
> prerequisite-patch-id: 81ce66bcf2bf46a082a6660f32cc72fd22aa81c6
> prerequisite-patch-id: 983a33d705bc24f9388e7949b1b8749a3864d736
> prerequisite-patch-id: 6dd76fbfb6f90276968441d69ea893b946be32b2
> prerequisite-patch-id: bfa235504e8fcdba6a1553a0534e9c9d4638ce01
> prerequisite-patch-id: 0de8efa65dfeae2eafc0a5d73ef8886c789d6c6f
> prerequisite-patch-id: 0cbbb2f2bf5363f6c9dca36d753698b4cf4beec1
> prerequisite-patch-id: c7a7678122c777f85e48dd50ef5b4afe686314eb
> prerequisite-patch-id: ee836f590508e4ab11c1fbc77419add5c12cb20b
> prerequisite-patch-id: b07eae786bb7c5c8e4463bf1ebeac4751a99f5c8
> prerequisite-patch-id: 1ec4d183f7e2cd4d8a677acec4bfec0bf8c48b07
> prerequisite-patch-id: f831001f8da976c05c831a2233bd54879caef69c
> prerequisite-patch-id: 1778e3526e0012241813f2f8477b1a5be5559e9d
> prerequisite-patch-id: e161d1e0eb4359bf4971a070a47a0b9199759ed6
> prerequisite-patch-id: 4567570456f8c40cf7324362d7cc8571cc38cfd9
> prerequisite-patch-id: 852b4a9a4c9ed2c210a479de15819592cdbdc8bc
> prerequisite-patch-id: 305d04abf69c86ae24e223de7fb6acde299091ad
> prerequisite-patch-id: 2d68b90cef0a633b3455c6b126df584c6c4af30a
> prerequisite-patch-id: e4862ffd3866e6ebdb828957b7d1e3d084239b97
> prerequisite-patch-id: 8f358c699225354b9cce18b7f2ce3e0742690ea0
> prerequisite-patch-id: e29c66c36c52e151346eb70863336081d8efd1d7
> prerequisite-patch-id: 52c2517116c295e7f272bffbe97a386079eeb5dd
> prerequisite-patch-id: 0d53bb3840ddb84fd4e5178f7c999f294a105d59
> prerequisite-patch-id: e366a2f2cfd1a13939f3764ab932379d0772ddbc
> prerequisite-patch-id: 4487678dd107884db032552d7cd0545d50fb6625
> --=20
> 2.56.1.915.g69d5ec7298-goog
>=20
>=20

