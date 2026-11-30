Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048078;
	b=AM7fEYk1kcneDvATZrUzrTNE8Nea2blR3CwJGM5BvKOAXsmeNgvushbG1m/LX77UnWil
	 /5ENeEZgAM9k+zxwZYztyjzQSyRwWURdoEN1QrsP9wS8/VN9YmQqtRcy+Vx4w9S2Gl+65
	 dWJcb7DUXihtDFXxwcSBf/vmu+A3kfjGklprGzRaUb9CEcTP1V5ZbdV2q4CKkBzmbMRxP
	 shSu5E1efF2lbhnTBZPzkypRSa9X82nDyiKWrSZhQjE2dLkxZ8d5fnGghtHCRZod3eWFg
	 m0N8QIK+hFEyFnjuf8HF5gVzMQKvDPJykaZa4Ql6TJ3DrP0LbItLc9H7pcRbCX2ywTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048078;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Content-Type:Mime-Version:Subject:
	 From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fkPiMjrTKGRRV4BP4hUiXaSSmP5wRSVLAmOtr33mujE=;
	b=vfRIyDBDVxe2YgXnRO5pOFjovBtndPggN1DlZRidGxu9MlKzRb3vmiJwgtH/sdor93zV
	 WJ3A06ZTbtzOIgEdTNEpBZfc4RaMnrbVRpVIh/y+IIjBXanlkbAiygdUzeBA71D5tyHRp
	 wwDYDvnbsOTS2Gby1i/tA7sCPHnHMlW8hwslb2Iva9iwBj3+XwTlIMdGIrCqSY+64rimF
	 qj3IGbOT5evqzmORYEyeedTYkIGmk0/Fctie9TPd487dOrZCjWdawAL2d5z7sfp/04s+g
	 ALRapd9zL6sUquNDJr5/Z9qOsJKXZQKhoIsO6DsZtLVjt59S1ML6EmtnnmBITX59lPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Po+L+U2A;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD516606A331;
	Mon, 30 Nov 2026 14:14:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD516606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Po+L+U2A
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUDYl9G1645312;
	Mon, 30 Nov 2026 14:14:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=fkPiMj
	rTKGRRV4BP4hUiXaSSmP5wRSVLAmOtr33mujE=; b=Po+L+U2AAvfesW9gXe3gzH
	FXp5l9NDkfunAMeVQbipales1yMbYi2HjGfcC1z0tyGEaTCcGaI1kBOZP75WPlMn
	S1++OquTtr7uOgemNsqd7VcBwvUvRlqPcqdDQL71agQF5Z9cjeAfTzSpHteO+aB/
	rz5Ja+xJxPu0lT5hudW0Hd3lzjEIippQLMW2zHfOMxfO301A3KRvujG4TIYT1LzG
	M4pQhRchiNsUEB8LdZXSIfZ+9ptPoNgFX9laSGg4+/8TnZUOhKGgVgN2XkYR5bef
	yqJn18OUhST9y1IPAGRrae8wBbVv//RDCZDj6hLq1r4BZkvwC+zcY29qe67X1p3A
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pmt04wv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 14:14:17 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUDJKcd090107;
	Mon, 30 Nov 2026 14:14:17 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j8byxvwxw-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 14:14:17 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com [10.20.54.106])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6AUEEFCj50463160
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 30 Nov 2026 14:14:15 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4A32120043;
	Mon, 30 Nov 2026 14:14:15 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CCA4320040;
	Mon, 30 Nov 2026 14:14:12 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.208.233])
	by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Mon, 30 Nov 2026 14:14:12 +0000 (GMT)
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
Subject: Re: [PATCH v5 01/11] perf tools: Add HEADER_BOOT_ID feature
From: Athira Rajeev <atrajeev@linux.ibm.com>
In-Reply-To: <20261130002045.1964237-2-namhyung@kernel.org>
Date: Mon, 30 Nov 2026 19:44:00 +0530
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>,
        Ian Rogers <irogers@google.com>, Jiri Olsa <jolsa@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        James Clark <james.clark@linaro.org>,
        Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>,
        LKML <linux-kernel@vger.kernel.org>, linux-perf-users@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <3D7D6E78-CB9D-4DD8-8DFA-CA16C8DC4AB4@linux.ibm.com>
References: <20261130002045.1964237-1-namhyung@kernel.org>
 <20261130002045.1964237-2-namhyung@kernel.org>
To: Namhyung Kim <namhyung@kernel.org>
X-Mailer: Apple Mail (2.3864.300.41.1.7)
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: iCl5RalV1seh2LMOLrSA1z8vzX89SPB4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1NiBTYWx0ZWRfXybQHWLD7om5m
 3qINqVrb5Z1Igxj2wG9z9qw4L0sFp+Ko2hza8+Q17Jzf/1fJmLb6teAKaZVF38Nn3FSXlohfAgy
 DXaL1RlBTvIHYVVknNAn8th45mbqdRly/sINWKQuk8tkjUUbuB323OiYve/pn/n1CvIPKbHWv3a
 pIAZqF/a1wMsycPItvFJj07Nazmjlol5WRm9boDfxvEdHa1gLSxvmHATLXkxK3dGOZib1NTC1Au
 Xxu2wRqlto2ObGI1Diic3UarQwTIzxvqUE3QC5hGpqXsbj4yvv1V3vI1h2z6H+Kg6ei6XEjzz3j
 ZgHa1PKzqTnSMPjfpgLkbBIEbAevriC8eGZ5+yAyoQ4OBPOWRk4pWie5PjVap+bLDG8EdEfYZUy
 sBcPR7iiyqfP2QC6kVG1lOW994hid6nciIYDFCKs5Vh/nVKSJQd3HIh0ZT5g0SKqWuhD0OkYvvZ
 lmGHv/k7QUYSpoVDdew==
X-Proofpoint-GUID: g6hgX3Z7OD4Ch7XCt_BfF2lba21tbTxJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1NiBTYWx0ZWRfX+jleXQ1jvRFQ
 M4Aj51JG0zy9VFYYlcu0q51SdRQPuEvfQL2YBQgO2Lc+A4GoThHJWkkmyX+wR1cds+wJKlu6YPM
 RO+sxT/l6/aii5oDD3qID3tSPduB4Ow=
X-Authority-Analysis: v=2.4 cv=U9cHnuru c=1 sm=1 tr=0 ts=6b0d84ba cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=FIPftEanFS3zMw4b7RcA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 phishscore=0 malwarescore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300056



> On 30 Nov 2026, at 5:50=E2=80=AFAM, Namhyung Kim <namhyung@kernel.org> =
wrote:
>=20
> Save /proc/sys/kernel/random/boot_id in the perf.data header and
> struct perf_env so post-processing tools can identify if it's the
> same kernel boot on which the data was recorded.
>=20
> Tested-by: Athira Rajeev <atrajeev@linux.ibm.com>
> Signed-off-by: Namhyung Kim <namhyung@kernel.org>

Hi Namhyung,

Thanks for v5. As a follow-up to the setns() count I mentioned on v4, I
compared v4 and v5 against the unpatched perf on the same recording
(6863-sample system-wide perf record, with a busy process in its own
mount namespace), tracing perf report with
strace -f -e trace=3Dsetns,openat,stat,newfstatat:

                      setns()  enters  empty enters  traced calls inside
  unpatched         6       3          -               -
  v4                    16       8          1              15
  v5                    14       7          0              15

The enter that did nothing in v4 is gone in v5, and the work done inside
the namespaces is the same. The counts were stable over repeated runs, =
no
setns() failed, and the report output is identical to the unpatched =
perf.

Tested on powerpc (ppc64le).

Tested-by: Athira Rajeev <atrajeev@linux.ibm.com>

> ---
> .../Documentation/perf.data-file-format.txt   |  5 +++
> tools/perf/builtin-inject.c                   |  1 +
> tools/perf/util/env.c                         | 44 +++++++++++++++++++
> tools/perf/util/env.h                         |  3 ++
> tools/perf/util/header.c                      | 28 ++++++++++++
> tools/perf/util/header.h                      |  1 +
> tools/perf/util/session.c                     |  1 +
> 7 files changed, 83 insertions(+)
>=20
> diff --git a/tools/perf/Documentation/perf.data-file-format.txt =
b/tools/perf/Documentation/perf.data-file-format.txt
> index 1f8e7d8e9ae21d73..359d6ef0c80aac26 100644
> --- a/tools/perf/Documentation/perf.data-file-format.txt
> +++ b/tools/perf/Documentation/perf.data-file-format.txt
> @@ -491,6 +491,11 @@ struct memory_range {
> u8 remote_region_id;
> }; [nr_memory_ranges]
>=20
> + HEADER_BOOT_ID =3D 36,
> +
> + A perf_header_string with the kernel boot ID read from
> + /proc/sys/kernel/random/boot_id.
> +
> other bits are reserved and should be ignored for now
> HEADER_FEAT_BITS =3D 256,
>=20
> diff --git a/tools/perf/builtin-inject.c b/tools/perf/builtin-inject.c
> index 3f3108fd39811017..0e01b14fa51676ab 100644
> --- a/tools/perf/builtin-inject.c
> +++ b/tools/perf/builtin-inject.c
> @@ -2307,6 +2307,7 @@ static bool keep_feat(struct perf_inject =
*inject, int feat)
> case HEADER_CPU_DOMAIN_INFO:
> case HEADER_CLN_SIZE:
> case HEADER_MEMORY_RANGES:
> + case HEADER_BOOT_ID:
> return true;
> /* Information that can be updated */
> case HEADER_BUILD_ID:
> diff --git a/tools/perf/util/env.c b/tools/perf/util/env.c
> index 9e8e5d1d822a55a6..f624ba98e23c6a77 100644
> --- a/tools/perf/util/env.c
> +++ b/tools/perf/util/env.c
> @@ -12,6 +12,7 @@
> #include <linux/string.h>
> #include <linux/zalloc.h>
> #include "cgroup.h"
> +#include <api/fs/fs.h>
> #include <errno.h>
> #include <sys/utsname.h>
> #include <stdlib.h>
> @@ -258,6 +259,7 @@ void perf_env__exit(struct perf_env *env)
> zfree(&env->os_release);
> zfree(&env->version);
> zfree(&env->arch);
> + zfree(&env->boot_id);
> zfree(&env->cpu_desc);
> zfree(&env->cpuid);
> zfree(&env->cmdline);
> @@ -401,6 +403,48 @@ const char *perf_env__os_release(struct perf_env =
*env)
> return release;
> }
>=20
> +static char *read_host_boot_id(void)
> +{
> + char *buf =3D NULL;
> + size_t sz;
> +
> + if (procfs__read_str("sys/kernel/random/boot_id", &buf, &sz) < 0)
> + return NULL;
> +
> + strim(buf);
> + return buf;
> +}
> +
> +const char *perf_env__boot_id(struct perf_env *env)
> +{
> + const char *boot_id;
> +
> + if (!env)
> + return NULL;
> +
> + mutex_lock(&env->lock);
> + if (env->boot_id) {
> + boot_id =3D env->boot_id;
> + goto out;
> + }
> +
> + /*
> + * If this is an offline target environment (set by perf_session on
> + * read or via HEADER_ARCH / HEADER_HOSTNAME), do not fall back to =
the
> + * host's boot_id when boot_id is not populated in the file.
> + */
> + if (env->offline || env->arch || env->hostname) {
> + boot_id =3D NULL;
> + goto out;
> + }
> +
> + env->boot_id =3D read_host_boot_id();
> + boot_id =3D env->boot_id;
> +out:
> + mutex_unlock(&env->lock);
> + return boot_id;
> +}
> +
> int perf_env__set_cmdline(struct perf_env *env, int argc, const char =
*argv[])
> {
> int i;
> diff --git a/tools/perf/util/env.h b/tools/perf/util/env.h
> index 6b2083e3640c375e..4180380f4533790a 100644
> --- a/tools/perf/util/env.h
> +++ b/tools/perf/util/env.h
> @@ -81,6 +81,7 @@ struct perf_env {
> char *os_release;
> char *version;
> char *arch;
> + char *boot_id;
> /* e_machine expanded from 16 to 32-bits for alignment. */
> u32 e_machine;
> u32 e_flags;
> @@ -154,6 +155,7 @@ struct perf_env {
> /* For fast cpu to numa node lookup via perf_env__numa_node */
> int *numa_map;
> int nr_numa_map;
> + bool offline;
>=20
> /* For real clock time reference. */
> struct {
> @@ -187,6 +189,7 @@ void perf_env__exit(struct perf_env *env);
> int perf_env__kernel_is_64_bit(struct perf_env *env);
> bool perf_arch_is_big_endian(const char *arch);
> const char *perf_env__os_release(struct perf_env *env);
> +const char *perf_env__boot_id(struct perf_env *env);
>=20
> int perf_env__set_cmdline(struct perf_env *env, int argc, const char =
*argv[]);
>=20
> diff --git a/tools/perf/util/header.c b/tools/perf/util/header.c
> index 9eec6deee190ff21..80fa9a896933a6ed 100644
> --- a/tools/perf/util/header.c
> +++ b/tools/perf/util/header.c
> @@ -494,6 +494,27 @@ static int write_version(struct feat_fd *ff,
> return do_write_string(ff, perf_version_string);
> }
>=20
> +static int write_boot_id(struct feat_fd *ff, struct evlist *evlist)
> +{
> + const char *boot_id =3D NULL;
> + char *buf =3D NULL;
> + size_t sz;
> + int ret;
> +
> + if (evlist && evlist__session(evlist))
> + boot_id =3D =
perf_env__boot_id(perf_session__env(evlist__session(evlist)));
> +
> + if (!boot_id) {
> + if (procfs__read_str("sys/kernel/random/boot_id", &buf, &sz) < 0)
> + return -1;
> + boot_id =3D strim(buf);
> + }
> +
> + ret =3D do_write_string(ff, boot_id);
> + free(buf);
> + return ret;
> +}
> +
> static int __write_cpudesc(struct feat_fd *ff, const char =
*cpuinfo_proc)
> {
> FILE *file;
> @@ -2079,6 +2100,11 @@ static void print_version(struct feat_fd *ff, =
FILE *fp)
> fprintf(fp, "# perf version : %s\n", ff->ph->env.version);
> }
>=20
> +static void print_boot_id(struct feat_fd *ff, FILE *fp)
> +{
> + fprintf(fp, "# boot id : %s\n", ff->ph->env.boot_id);
> +}
> +
> static void print_cmdline(struct feat_fd *ff, FILE *fp)
> {
> int nr, i;
> @@ -3022,6 +3048,7 @@ FEAT_PROCESS_STR_FUN(osrelease, os_release);
> FEAT_PROCESS_STR_FUN(version, version);
> FEAT_PROCESS_STR_FUN(cpudesc, cpu_desc);
> FEAT_PROCESS_STR_FUN(cpuid, cpuid);
> +FEAT_PROCESS_STR_FUN(boot_id, boot_id);
>=20
> static int process_arch(struct feat_fd *ff, void *data __maybe_unused)
> {
> @@ -4496,6 +4523,7 @@ const struct perf_header_feature_ops =
feat_ops[HEADER_LAST_FEATURE] =3D {
> FEAT_OPR(E_MACHINE, e_machine, false),
> FEAT_OPR(CLN_SIZE, cln_size, false),
> FEAT_OPR(MEMORY_RANGES, memory_ranges, false),
> + FEAT_OPR(BOOT_ID, boot_id, false),
> };
>=20
> struct header_print_data {
> diff --git a/tools/perf/util/header.h b/tools/perf/util/header.h
> index 765037762758ca11..5bbf16342b4d26d8 100644
> --- a/tools/perf/util/header.h
> +++ b/tools/perf/util/header.h
> @@ -57,6 +57,7 @@ enum {
> HEADER_E_MACHINE,
> HEADER_CLN_SIZE,
> HEADER_MEMORY_RANGES,
> + HEADER_BOOT_ID,
> HEADER_LAST_FEATURE,
> HEADER_FEAT_BITS =3D 256,
> };
> diff --git a/tools/perf/util/session.c b/tools/perf/util/session.c
> index 4e11eabbbe6fde1b..4d9450ef5df8e9ce 100644
> --- a/tools/perf/util/session.c
> +++ b/tools/perf/util/session.c
> @@ -179,6 +179,7 @@ struct perf_session *__perf_session__new(struct =
perf_data *data,
> session->data =3D data;
>=20
> if (perf_data__is_read(data)) {
> + session->header.env.offline =3D true;
> ret =3D perf_session__open(session);
> if (ret < 0)
> goto out_delete;
> --=20
> 2.56.1.839.g22a8290db9-goog
>=20

