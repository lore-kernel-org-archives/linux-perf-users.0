Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796965925;
	b=b1uKUcaM0VIFGa4Tcva4bf2QB6W3V+x5UAh81k6SKiJD4gwiJZk/rrT6VQL5oUiAvlTy
	 XYtvV87pnmMVmT9wgcDgp8HsGePHrSV4s+Mf9w9ZuffvEQyqy7HEAHJzhbrxyjCT6mmH/
	 ZS/Uvwap2GAqEEBITBXCgLPkf7AtgBG/O8iqMxkye3Ch+w/rfI+PgSeKs7FhziZieFXMT
	 /ZsjF8YHdQWo32YGLXJ/AnNjJHPe8uokBjAzS0n80eWuWQOsAffPs+0Bus/qYbPfq+0QM
	 BHed5mLRCSKLLNk7TD/ZnXXQxnnqQr4s5O5/RbPlVV0XswnGZU00KThvt5/D0hpAqXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965925;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PzE5ARsrBoioZ3HrcnwcPdNj20No0hYrWd2ONRYrgk0=;
	b=TIZUW0Q6GeX5br0CXhRJ1+usQ62NP8NA6t/eer3ZrsTVPpWttOUitGUGBy3EcIffkXwU
	 EPsdGOUERD3HMI6mRvC0akLXPHF8+F6giPh0ONzginx56KzoHiTTgfTK89ug2u9vdA7md
	 SYERtThWUHqpoF68ZW3a7eNbulaj1kPR/pMADmlHEczbH0O1aLdDU1CrQACHXaWN49sv3
	 PCQDY71KpEmo5ARwIrmnNQeNcLpG3+LTK4vqOtgg/Ja9nvcH/PasR9bc8ZVz2oPdEe7Hy
	 59vvmdlcjsf7QptfZ1Ov1y2nyLBq6+Na9l97nD8bSvNfk8mdSCKFuvlx9h2BOd7tzKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RhoSgLKC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A76E2606A325
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 05:12:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RhoSgLKC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 689CC1F00A04;
	Fri, 11 Dec 2026 05:12:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796965925;
	bh=PzE5ARsrBoioZ3HrcnwcPdNj20No0hYrWd2ONRYrgk0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RhoSgLKCi/GM5sISZHhPoOB0azhIxfESaxjjd4J/WN7CxTZdca1Zju/sXG7RgNruq
	 Zb0Y5RNi2IsXFkr4hxoEsQf4TiF+jPEvDUQPsz7SwtMIymEmtHCPRolDzv9A73sbR/
	 gMlTkBmrsKamxTdjJtxhOkTX9EyPTIGUzJqn+JVUvigBpmrM5NXnTOoCKqYZzjQPF2
	 cffSrAvfNN/kXGFaZgcEb/YJhRjezt3tyBYIVrtnUZJHOnyUDaZsWyA8iRoQe2yIh0
	 gEjTDPc9RHUWw+L4U7WNckJhqvWbIt6Fb2ZjO2a9RcngL7Vf8mil6nK+Ea+1T9YZ1f
	 3zdFyGrIWp6Iw==
Message-ID: <sashiko-outbox-262597@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1] perf record: Don't request a callchain for user-only
 LBR call graphs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andi Kleen" <ak@linux.intel.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261211045449.2690082-1-ak@linux.intel.com>
References: <20261211045449.2690082-1-ak@linux.intel.com>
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
Date: Fri, 11 Dec 2026 05:12:05 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] perf: NULL callchain dereference in callchain__printf() via
  dump_sample()
- [Medium] perf: opts->all_user in evsel__config() strips CALLCHAIN too
  broadly
- [Medium] perf: synthetic callchain causes data-convert-json to emit
  empty arrays
- [Medium] perf: stale TLS callchain cursor reused when branch_stack->nr
  is 0
- [Medium] perf: intel_pt_do_synth_pebs_sample() drops callchains and
  crashes on -D
- [Medium] perf: evsel__lbr_callstack_without_callchain() misclassifies
  -j u,stack
- [Medium] perf: evsel__fallback() leaves PERF_SAMPLE_CALLCHAIN set for
  user-only LBR
- [Low] perf: stale synth_sample_type after evsel__reset_callgraph() and
  resets
- [Low] perf test: unconditional head on missing file in
  lbr_user_callgraph_test()
--

commit f0d5484894d6de71f7ff9be1f3af47c858c9bf8e
Author: Andi Kleen <ak@kernel.org>

perf record: Don't request a callchain for user-only LBR call graphs

This commit stops requesting PERF_SAMPLE_CALLCHAIN for user-only
--call-graph lbr events so large PEBS can remain enabled, and synthesizes
a one-entry PERF_CONTEXT_USER callchain when parsing samples so perf
report and perf script still reconstruct user stacks from the LBR.

> diff --git a/tools/perf/tests/shell/record_lbr.sh b/tools/perf/tests/shel=
l/record_lbr.sh
> index 6b6af59db8713..afc4021478e92 100755
> --- a/tools/perf/tests/shell/record_lbr.sh
> +++ b/tools/perf/tests/shell/record_lbr.sh
> @@ -69,6 +69,47 @@ lbr_callgraph_test() {
>    echo "$test [Success]"
>  }
> =20
> +# A user-only event records only the LBR call stack (no kernel callchain=
);
> +# the callchain must still be reconstructed: test_loop is called from th=
func.
> +check_lbr_user_callgraph() {
> +  # Verify PERF_SAMPLE_CALLCHAIN (0x20) is not set in the recorded sampl=
e_type
> +  if perf evlist -v -i "${perfdata}" 2>&1 | grep -q 'CALLCHAIN'
> +  then
> +    return 1
> +  fi
> +  perf report --stdio -i "${perfdata}" > "${perfdata}".txt 2>&1 || retur=
n 1

[ ... ]

> +  elif [ $ret -eq 1 ]; then
> +    head -40 "${perfdata}".txt
> +    echo "$test [Failed missing callchain]"
> +    err=3D1
> +    return
> +  fi

[Severity: Low]
Can head -40 fail and abort the rest of record_lbr.sh when the CALLCHAIN
check fails?

check_lbr_user_callgraph() returns 1 before creating ${perfdata}.txt, and
lbr_user_callgraph_test() re-enables set -e before running head.  If
${perfdata}.txt does not exist (for example if lbr_callgraph_test()
skipped), head exits non-zero and aborts the remaining LBR tests; if it
exists from the earlier test, it prints stale output.

> diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
> index d060fca8090f6..00cd9b3e95761 100644
> --- a/tools/perf/util/evsel.c
> +++ b/tools/perf/util/evsel.c
> @@ -467,6 +467,8 @@ static void evsel__init(struct evsel *evsel,
>  	perf_evsel__object.init(evsel);
>  	evsel->sample_size =3D __evsel__sample_size(attr->sample_type);
>  	evsel__calc_id_pos(evsel);
> +	if (evsel__lbr_callstack_without_callchain(evsel))
> +		evsel->synth_sample_type |=3D PERF_SAMPLE_CALLCHAIN;

[Severity: Medium]
Can setting PERF_SAMPLE_CALLCHAIN in synth_sample_type unconditionally
here cause a NULL pointer dereference in dump_sample()?

evsel__has_callchain() now returns true for every sample of this evsel,
while __evsel__parse_sample() leaves data->callchain as NULL whenever
data->branch_stack->nr =3D=3D 0 (such as at thread start or after all calls
return).  Under perf report -D, dump_sample() checks only
evsel__has_callchain(evsel) and calls callchain__printf() ->
callchain__lbr_callstack_printf(), both of which dereference
sample->callchain->nr unconditionally and crash with SIGSEGV.

[ ... ]

> @@ -1120,6 +1122,19 @@ static void __evsel__config_callchain(struct evsel=
 *evsel, const struct record_o
>  							PERF_SAMPLE_BRANCH_NO_CYCLES |
>  							PERF_SAMPLE_BRANCH_NO_FLAGS |
>  							PERF_SAMPLE_BRANCH_HW_INDEX;
> +				/*
> +				 * For a user-only event the callchain is built from
> +				 * the sample IP and the LBR call stack (see
> +				 * resolve_lbr_callchain_sample()); a kernel callchain
> +				 * would only add the frame-pointer user stack that is
> +				 * discarded, and it prevents large PEBS, forcing a PMI
> +				 * per sample. Request only the branch stack unless
> +				 * user callchains are excluded.
> +				 */
> +				if (attr->exclude_kernel && !attr->exclude_callchain_user) {
> +					evsel__reset_sample_bit(evsel, CALLCHAIN);
> +					evsel->synth_sample_type |=3D PERF_SAMPLE_CALLCHAIN;
> +				}

[Severity: Low]
Should PERF_SAMPLE_CALLCHAIN also be cleared from synth_sample_type when
callgraphs or branch stacks are later disabled?

Later in evsel__config(), evsel__reset_callgraph() (for per-event
call-graph=3Dno), EVSEL__CONFIG_TERM_BRANCH (branch_type=3Dno), and the
dummy/offcpu event fixups clear BRANCH_STACK without clearing
evsel->synth_sample_type.  Live tools such as perf top and perf trace
then still observe evsel__has_callchain(evsel) as true even after
callchain collection was disabled.

[ ... ]

> @@ -1815,11 +1830,23 @@ void evsel__config(struct evsel *evsel, const str=
uct record_opts *opts,
>  	if (opts->all_user) {
>  		attr->exclude_kernel =3D 1;
>  		attr->exclude_user   =3D 0;
> +		if ((attr->sample_type & PERF_SAMPLE_BRANCH_STACK) &&
> +		    (attr->branch_sample_type & PERF_SAMPLE_BRANCH_CALL_STACK) &&
> +		    !attr->exclude_callchain_user) {
> +			evsel__reset_sample_bit(evsel, CALLCHAIN);
> +			evsel->synth_sample_type |=3D PERF_SAMPLE_CALLCHAIN;
> +		}
>  	}

[Severity: Medium]
Is this check too broad compared to
evsel__lbr_callstack_without_callchain()?

It resets PERF_SAMPLE_CALLCHAIN without verifying that
PERF_SAMPLE_CALLCHAIN was set, PERF_SAMPLE_BRANCH_USER is set, and
PERF_SAMPLE_BRANCH_KERNEL | PERF_SAMPLE_BRANCH_HV are clear.  With
perf record --all-user -g -j stack, this strips PERF_SAMPLE_CALLCHAIN at
record time, and on readback evsel__lbr_callstack_without_callchain()
returns false because PERF_SAMPLE_BRANCH_USER is unset, silently losing
all callchains.

Without -g or --call-graph, --all-user -j stack also spuriously sets
PERF_SAMPLE_CALLCHAIN in synth_sample_type even though no callgraph was
requested.

>  	if (opts->all_kernel) {
>  		attr->exclude_kernel =3D 0;
>  		attr->exclude_user   =3D 1;
> +		if ((attr->sample_type & PERF_SAMPLE_BRANCH_STACK) &&
> +		    (attr->branch_sample_type & PERF_SAMPLE_BRANCH_CALL_STACK) &&
> +		    (evsel->synth_sample_type & PERF_SAMPLE_CALLCHAIN)) {
> +			evsel__set_sample_bit(evsel, CALLCHAIN);
> +			evsel->synth_sample_type &=3D ~PERF_SAMPLE_CALLCHAIN;
> +		}
>  	}

[Severity: Medium]
Does evsel__fallback() need the same handling when it switches an event
to exclude_kernel =3D 1?

When evsel__open() fails with EACCES under perf_event_paranoid >=3D 2,
evsel__fallback() sets exclude_kernel =3D 1 after evsel__config() without
clearing PERF_SAMPLE_CALLCHAIN or updating synth_sample_type.  On a
fixed-period PEBS event with --user-callchains, the retry succeeds with
PERF_SAMPLE_CALLCHAIN still set, disabling PERF_X86_EVENT_LARGE_PEBS and
defeating the optimization; without --user-callchains, the retry fails
again with EACCES because perf_event_open() still sees
PERF_SAMPLE_CALLCHAIN with !exclude_callchain_kernel.

If a subsequent fallback to cpu-clock or task-clock clears
exclude_kernel, PERF_SAMPLE_CALLCHAIN would correspondingly need to be
restored as done for opts->all_kernel.

[ ... ]

> @@ -3719,6 +3746,22 @@ int __evsel__parse_sample(struct evsel *evsel, uni=
on perf_event *event,
>  			OVERFLOW_CHECK(array, sz, max_size);
>  			array =3D (void *)array + sz;
>  		}
> +
> +		/*
> +		 * A user-only LBR call stack recorded without a callchain: give
> +		 * the sample a user-context callchain so that
> +		 * resolve_lbr_callchain_sample() builds the stack from the IP
> +		 * and the LBR entries, as when a callchain was recorded.
> +		 */
> +		if (evsel__lbr_callstack_without_callchain(evsel) &&
> +		    data->branch_stack->nr > 0) {

[Severity: Medium]
Can leaving data->callchain NULL when branch_stack->nr =3D=3D 0 reuse a sta=
le
callchain cursor in perf report?

When a sample with branch_stack->nr =3D=3D 0 follows one with
branch_stack->nr > 0, sample__resolve_callchain() returns early on
sample->callchain =3D=3D NULL without resetting the TLS cursor, and
iter_finish_cumulative_entry() did not reset it after the previous
sample.  In perf report's default cumulative mode (--children),
iter_prepare_cumulative_entry() then rewinds that stale cursor and
credits the new sample's period to the previous sample's callers.

> +			static struct {
> +				u64 nr;
> +				u64 ips[1];
> +			} user_callchain =3D { .nr =3D 1, .ips =3D { PERF_CONTEXT_USER } };
> +
> +			data->callchain =3D (struct ip_callchain *)&user_callchain;
> +		}

[Severity: Medium]
Does this synthetic PERF_CONTEXT_USER-only callchain break perf data
convert --to-json?

process_sample_event() in tools/perf/util/data-convert-json.c walks
sample->callchain directly without calling thread__resolve_callchain().
Because sample->callchain is non-NULL, it skips the fallback branch that
outputs sample->ip, ignores PERF_CONTEXT_USER (ip >=3D PERF_CONTEXT_MAX),
and emits an empty "callchain": [] array for every sample with
branch_stack->nr > 0.

> diff --git a/tools/perf/util/evsel.h b/tools/perf/util/evsel.h
> index 53f3641b66e18..58f5e193073b1 100644
> --- a/tools/perf/util/evsel.h
> +++ b/tools/perf/util/evsel.h
> @@ -559,6 +559,25 @@ static inline bool evsel__has_branch_callstack(const=
 struct evsel *evsel)
>  	return evsel->core.attr.branch_sample_type & PERF_SAMPLE_BRANCH_CALL_ST=
ACK;
>  }
> =20
> +/*
> + * perf record --call-graph lbr on a user-only event records the LBR call
> + * stack without PERF_SAMPLE_CALLCHAIN, so that large PEBS stays enabled=
; the
> + * callchain is synthesized from the sample IP and the LBR when parsing.
> + */
> +static inline bool evsel__lbr_callstack_without_callchain(const struct e=
vsel *evsel)
> +{
> +	const struct perf_event_attr *attr =3D &evsel->core.attr;
> +
> +	return (attr->sample_type & PERF_SAMPLE_BRANCH_STACK) &&
> +	       !(attr->sample_type & PERF_SAMPLE_CALLCHAIN) &&
> +	       (attr->branch_sample_type & PERF_SAMPLE_BRANCH_CALL_STACK) &&
> +	       (attr->branch_sample_type & PERF_SAMPLE_BRANCH_USER) &&
> +	       !(attr->branch_sample_type & (PERF_SAMPLE_BRANCH_KERNEL |
> +					     PERF_SAMPLE_BRANCH_HV)) &&
> +	       attr->exclude_kernel &&
> +	       !attr->exclude_callchain_user;
> +}

[Severity: Medium]
Can evsel__lbr_callstack_without_callchain() misclassify explicit
branch-only -j u,stack recordings as callgraphs?

A file recorded with perf record -e cycles:u -j u,stack (without -g or
--call-graph) matches every condition here, so evsel__init() sets
PERF_SAMPLE_CALLCHAIN in synth_sample_type.  That causes perf script
(setup_output_fields()) to switch from single-line output to multi-line
callchain output and perf report (report__setup_sample_type()) to enable
callchain mode even though callgraphs were never requested.

> diff --git a/tools/perf/util/intel-pt.c b/tools/perf/util/intel-pt.c
> index 8c21c9f52d572..f359e6bb746d5 100644
> --- a/tools/perf/util/intel-pt.c
> +++ b/tools/perf/util/intel-pt.c
> @@ -2580,7 +2580,9 @@ static int intel_pt_do_synth_pebs_sample(struct int=
el_pt_queue *ptq, struct evse
>  	}
> =20
>  	ret =3D intel_pt_deliver_synth_event(pt, event, &sample,
> -					   sample_type | evsel->synth_sample_type);
> +					   sample_type |
> +					   (sample.callchain ? evsel->synth_sample_type :
> +					    (evsel->synth_sample_type & ~PERF_SAMPLE_CALLCHAIN)));
>  	perf_sample__exit(&sample);
>  	return ret;
>  }

[Severity: Medium]
Does masking PERF_SAMPLE_CALLCHAIN only in the type argument still drop
LBR callchains and crash under -D for PEBS-via-PT events?

Earlier in intel_pt_do_synth_pebs_sample(), sample.callchain is only
populated when sample_type & PERF_SAMPLE_CALLCHAIN is set, so it remains
NULL for user-only LBR callstack events even though sample.branch_stack
is filled in.  Because intel_pt_deliver_synth_event() delivers &sample
directly via perf_session__deliver_synth_event() without running
__evsel__parse_sample(), thread__resolve_callchain_sample() skips
resolve_lbr_callchain_sample() and drops all LBR callchains, while under
-D dump_sample() still sees evsel__has_callchain(evsel) via
evsel->synth_sample_type and crashes with SIGSEGV in callchain__printf().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211045449.2690=
082-1-ak@linux.intel.com?part=3D1
