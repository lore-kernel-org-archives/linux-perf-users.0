Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967081;
	b=Yr8KeAK5kwpJNEyAmMwdAZVnG8lZSfLbhaeJfsAxqRKdXwS3g80TsDoRuthsGzHwiW3O
	 PwTCXgeUxdFr8JnUVzd/eFH/pbPuEghozmN9FpwQUD5rRzioOGqaFRqvAbWUY7dMImrjw
	 DpXCuz6qrRUvjse9p/cqatHADC1tbhCqPLOOc7JkjlDXmTXNPKofgShtj76fVYDsBzsJy
	 BoEiFF8EtowQnMwJ15UFHK5JMFT9gq+BaoYCxIB29iNmtCFkqjh6BGMpVHxaOHKbcrTV9
	 O0m6A8BoNsTdzbDfSoe4V/aXfZNXHMdkbg7stcqvLCK/IjNrCcb3HI8LmnbJ6hgtWHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967081;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X5svHlU5Uo7IFSXzlVRqZ+Tc4e3GM5lutQDccK9EY+o=;
	b=KeqGjM8kFtFGYVf/eKHPC8M+3pwMritZsBM0qpiSBQmi0SxepqvyxPYmNBntVHhsvggH
	 W+LrEd1E6Flt0btHiGjx83k5dX6DJ2qAa5BEZujMvdqGDSbtFlq0/GNPsGcflxNXd5A50
	 LeFYxu8j8tQ2iCzerFhxfwsQ0lNbdsSXHfC0HgjyqzjWupNb3sPnXuWcQSyxf7jwrvYFI
	 /VQk076JNEEzwqTUvC1bk9n15DDmhJrD6nTZUnOWAdCSf+uyqTYbJky8Uit4AtLT0aFuo
	 trCNfRLKpTUcIJ/8WYPfjQdxzGi0wdzqk6kyRMDsinU8QsbGHp78HRTHnHF4zQN92kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=icDRY9On;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC92A606A31A
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 05:31:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=icDRY9On
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48F451F0092B;
	Fri, 11 Dec 2026 05:31:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796967081;
	bh=X5svHlU5Uo7IFSXzlVRqZ+Tc4e3GM5lutQDccK9EY+o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=icDRY9OnhGggkKv8ESgdn+m18OYZYBBmoqU43wh/dnZhhDFhrOKDFkQoHS9LisMo+
	 EAaZoKnKMmBqPn5xcXYkm/Ck+9lKAb9WA28AMKJEjxgLS85ljoYKYu7uFLSxN7h3DW
	 mYhhjW+rtrqSDInk9BhvFTlElrEr+ezdKjxaGHBOdv3skvPyCSVWZagzeVRJBUtsS1
	 MRh7QXo4IHaAjXfdFfWFBpBniX1FqMDXwi0MUmgpRfwaYqrjQQzRoQQwtCsC1W+QsZ
	 V+LbfDaIM415KOuCklJHS6tpBdPc00BeS9VOTNEGy8eCZgx1rMD9DIGNeahR5/1ALv
	 3ENi5vLeaI3Jg==
Message-ID: <sashiko-outbox-262603@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 2/2] perf diff: Show branch details and add --asm and
 --br-cntr to --stream
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andi Kleen" <ak@linux.intel.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261211051350.2708575-2-ak@linux.intel.com>
References: <20261211051350.2708575-1-ak@linux.intel.com>
 <20261211051350.2708575-2-ak@linux.intel.com>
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
Date: Fri, 11 Dec 2026 05:31:20 +0000

Thank you for your contribution! Sashiko AI review found 14 potential
issues to consider:
- [Medium] perf: NULL dereference of env->pmu_caps via
  callchain_list__account_br_cntr()
- [Medium] perf diff: callchain_list__block_start() always fails under
  ORDER_CALLER
- [Medium] perf diff: callchain_list__count_block_insns() breaks on
  identity maps
- [Medium] perf: unterminated fmemopen() buffer in stream_dump_insn()
- [Medium] perf: single grab_bb() failure disables --asm for rest of
  stream chain
- [Medium] perf: unconditional symbol__annotate() regression and bad
  error check
- [Low] perf: partial state mutation before br_cntr error return in
  match_chain()
- [Low] perf tools: add_callchain_ip() reset breaks cursor->evsel and
  br_cntr
- [Low] perf: callchain_streams_report() omits es_pair branch counter
  legend
- [Low] perf: missing explicit <errno.h> in stream.c and <stdbool.h> in
  stream.h
- [Low] perf: commit message falsely claims dynamic column widths in
  stream.c
- [Low] perf: callchain_list__collect_block_asm() overruns end when ip
  skips end
- [Low] perf callchain: callchain_list grows to 152B with alignment hole
- [Low] perf diff: callchain_list__count_block_insns() checks
  symbol__annotate() < 0
--

commit 7579274bf81495296dbd7686233f7bb34149a710
Author: Andi Kleen <ak@kernel.org>

perf diff: Show branch details and add --asm and --br-cntr to --stream

This commit displays LBR branch details (branch type, misprediction
rate/counts, abort rate, per-branch cycles with running total, and
basic-block IPC) in perf diff --stream output, and adds --asm and
--br-cntr options for basic-block disassembly and branch counter display.

> Track mispred_count, from_count, and per-branch br_cntr counters in
> struct callchain_list, propagate branch_stack_cntr through
> thread__resolve_callchain_sample() and remove_loops(), and compute
> column widths dynamically in stream reporting. Add a shell test in
> tests/shell/diff.sh covering --stream --asm and branch flags output.

[Severity: Low]
Does this patch actually compute column widths dynamically?
stream_col_width() returns a fixed 72 when --asm is set and 65 otherwise,
without measuring entries or accounting for --br-cntr.

[ ... ]

> diff --git a/tools/perf/util/callchain.c b/tools/perf/util/callchain.c
> index 4e4696cfa6d45..ca6b54ae18d2c 100644
> --- a/tools/perf/util/callchain.c
> +++ b/tools/perf/util/callchain.c

[ ... ]

> @@ -627,6 +631,52 @@ create_child(struct callchain_node *parent, bool inh=
erit_children)
>  /*
>   * Fill the node with callchain values
>   */
> +static int callchain_list__account_br_cntr(struct callchain_list *call,
> +					   struct evsel *evsel, u64 br_cntr)
> +{

[ ... ]

> +	if (!total_nr || !env)
> +		return 0;
> +
> +	perf_env__find_br_cntr_info(env, NULL, &width);
> +	if (!width || width >=3D 64)
> +		return 0;

[Severity: Medium]
Can perf_env__find_br_cntr_info() dereference a NULL env->pmu_caps here?

tools/perf/util/env.c:perf_env__find_br_cntr_info() {
    ...
	if (width) {
		*width =3D env->cpu_pmu_caps ? env->br_cntr_width :
					     env->pmu_caps->br_cntr_width;
	}
}

If a perf.data file contains PERF_SAMPLE_BRANCH_COUNTERS samples with a
non-zero branch_stack_cntr but omits HEADER_CPU_PMU_CAPS and
HEADER_PMU_CAPS, both env->cpu_pmu_caps and env->pmu_caps stay NULL, so
this call crashes perf with SIGSEGV even without --br-cntr.

[ ... ]

> @@ -852,6 +919,9 @@ static enum match_result match_chain(struct callchain=
_cursor_node *node,
>  			 */
>  			if (cnode->brtype_stat && cnode->brtype_stat->branch_to)
>  				cnode->brtype_stat->branch_to =3D false;
> +			if (callchain_list__account_br_cntr(cnode, evsel,
> +							    node->br_cntr) < 0)
> +				return MATCH_ERROR;
>  			cnode->cycles_count +=3D node->branch_flags.cycles;
>  			cnode->iter_count +=3D node->nr_loop_iter;
>  			cnode->iter_cycles +=3D node->iter_cycles;

[Severity: Low]
Does returning MATCH_ERROR here leave cnode partially updated when
callchain_list__account_br_cntr() fails with -ENOMEM?

match_chain() has already incremented cnode->branch_count and cleared
cnode->brtype_stat->branch_to before calling
callchain_list__account_br_cntr().  Returning MATCH_ERROR aborts the
sample in append_chain() without updating from_count or cycles_count,
leaving branch_count inflated and branch_to cleared.

[ ... ]

> diff --git a/tools/perf/util/callchain.h b/tools/perf/util/callchain.h
> index 23f59b3897994..e4d66632192c8 100644
> --- a/tools/perf/util/callchain.h
> +++ b/tools/perf/util/callchain.h
> @@ -128,7 +128,10 @@ struct callchain_list {
>  	u64			iter_cycles;
>  	struct branch_type_stat *brtype_stat;
>  	u64			predicted_count;
> +	u64			mispred_count;
>  	u64			abort_count;
> +	int			br_cntr_nr;
> +	u64			*br_cntr;
>  	struct /* for TUI */ {
>  		bool		unfolded;
>  		bool		has_children;

[Severity: Low]
Does placing int br_cntr_nr before u64 *br_cntr introduce a 4-byte
alignment hole and grow struct callchain_list from 128 bytes to 152 bytes?

struct callchain_list is allocated per callchain frame in fill_node() even
when branch stacks and branch counters are unused.  Placing br_cntr_nr
after br_cntr removes the hole, and moving mispred_count into the optional
struct branch_type_stat (which is already guaranteed non-NULL at every
write and read of mispred_count) shrinks the struct further to 136 bytes.

[ ... ]

> diff --git a/tools/perf/util/machine.c b/tools/perf/util/machine.c
> index 5fbc5941a2bcd..cbc3d25979974 100644
> --- a/tools/perf/util/machine.c
> +++ b/tools/perf/util/machine.c

[ ... ]

> @@ -2965,13 +2972,17 @@ static int thread__resolve_callchain_sample(struc=
t thread *thread,
>  		memset(iter, 0, sizeof(struct iterations) * nr);
> -		nr =3D remove_loops(be, nr, iter);
> +		nr =3D remove_loops(be, br_cntr, nr, iter);
> =20
> +		cursor->evsel =3D evsel;
>  		for (i =3D 0; i < nr; i++) {
>  			err =3D add_callchain_ip(thread, cursor, parent,
>  					       root_al,
> @@ -2980,10 +2991,14 @@ static int thread__resolve_callchain_sample(struc=
t thread *thread,
>  					       NULL, be[i].from, symbols);
> =20
>  			if (!err) {
> +				struct callchain_cursor_node **before =3D cursor->last;
> +
>  				err =3D add_callchain_ip(thread, cursor, parent, root_al,
>  						       NULL, be[i].from,
>  						       true, &be[i].flags,
>  						       &iter[i], 0, symbols);
> +				if (!err && br_cntr && br_cntr[i] && cursor->last !=3D before && *be=
fore)
> +					(*before)->br_cntr =3D br_cntr[i];
>  			}
>  			if (err =3D=3D -EINVAL)
>  				break;

[Severity: Low]
Can add_callchain_ip() reset cursor mid-loop and break cursor->evsel and
br_cntr attachment?

When --ignore-callees matches a symbol, add_callchain_ip() calls
callchain_cursor_reset(cursor), which now clears cursor->evsel to NULL and
resets cursor->last to &cursor->first.  Because cursor->evsel is only set
before the loop, any match drops branch counter accounting for the rest of
the sample.

In addition, if be[i].from triggers the reset, before still points into
the pre-reset cached node list, so (*before)->br_cntr =3D br_cntr[i] either
skips the write or writes into an inactive cached node instead of the new
root node.

[ ... ]

> diff --git a/tools/perf/util/stream.c b/tools/perf/util/stream.c
> index 7bccd23783444..3e2303b2fab0f 100644
> --- a/tools/perf/util/stream.c
> +++ b/tools/perf/util/stream.c
> @@ -6,12 +6,23 @@
>   */
> =20
>  #include <inttypes.h>
> +#include <stdio.h>
>  #include <stdlib.h>
> +#include <string.h>

[Severity: Low]
stream_asm_lines__push() returns -ENOMEM, but tools/perf/util/stream.c
does not include <errno.h>.  Similarly, tools/perf/util/stream.h uses bool
in struct stream_report_opts without including <stdbool.h>.  Relying on
transitive includes can break musl builds or future header cleanups.

[ ... ]

> +static void stream_dump_insn(struct perf_insn *x, uint64_t ip,
> +			     u8 *inbuf, int inlen, int *lenp,
> +			     char *bf, size_t bfsize)
> +{
> +	FILE *fp;
> +
> +	bf[0] =3D '\0';
> +	fp =3D fmemopen(bf, bfsize, "w");
> +	if (!fp) {
> +		scnprintf(bf, bfsize, "%s", dump_insn(x, ip, inbuf, inlen, lenp));
> +		return;
> +	}
> +
> +	perf_insn__fprintf_asm(x, ip, inbuf, inlen, lenp, true, fp);
> +	fclose(fp);
> +}

[Severity: Medium]
Can stream_dump_insn() leave bf unterminated and cause a stack buffer
over-read in callchain_list__collect_block_asm()?

Under POSIX fmemopen() semantics, a write-mode stream only appends a
terminating NUL on flush or close if space remains.  With libcapstone on
x86, print_insn_x86() writes demangled symbol names into fp that can fill
all 256 bytes of the uninitialized insnbuf stack buffer, causing
scnprintf() to read past insnbuf.  Passing bfsize - 1 to fmemopen() and
setting bf[bfsize - 1] =3D '\0' avoids the over-read.

[ ... ]

> +	for (off =3D 0; off < len; off +=3D ilen) {
> +		u64 ip =3D start + off;
> +
> +		ilen =3D 0;
> +		stream_dump_insn(&x, ip, buffer + off, len - off, &ilen,
> +				 insnbuf, sizeof(insnbuf));
> +		scnprintf(linebuf, sizeof(linebuf), "        %016" PRIx64 "  %s",
> +			  ip, insnbuf);
> +		if (stream_asm_lines__push(sal, linebuf) < 0)
> +			break;
> +		if (ip =3D=3D end || ilen <=3D 0)
> +			break;
> +	}

[Severity: Low]
Should this loop stop on ip >=3D end rather than ip =3D=3D end?

grab_bb() reads end - start + MAXINSN bytes so the final instruction at
end can be decoded.  On variable-length ISAs such as x86, if decoding from
start steps over end (for example when diffing a rebuilt binary), ip =3D=3D
end never matches and the loop prints up to MAXINSN bytes of instructions
past the basic block.

[ ... ]

> +	} else {
> +		bool skipped_own_to =3D false;
> +
> +		pos =3D chain;
> +		while (pos->list.prev !=3D &cnode->val) {
> +			pos =3D list_prev_entry(pos, list);
> +			if (!pos->branch_count)
> +				continue;
> +			if (!skipped_own_to) {
> +				skipped_own_to =3D true;
> +				continue;
> +			}
> +			if (pos->brtype_stat && pos->brtype_stat->branch_to)
> +				return pos;
> +			return NULL;
> +		}
> +	}

[Severity: Medium]
Does the ORDER_CALLER walk in callchain_list__block_start() always return
NULL?

In thread__resolve_callchain_sample(), ORDER_CALLER still appends each
branch as (be[i].to, be[i].from) oldest-first, so cnode->val holds
[be[0].to, be[0].from, be[1].to, be[1].from, ...].  Walking backward from
be[k].from and skipping only one branch entry (be[k].to) lands on
be[k-1].from where branch_to is false and returns NULL immediately.

When call-graph.order =3D caller is set in perfconfig, this disables
basic-block IPC calculation and degrades --asm output to single-instruction
disassembly.

[ ... ]

> +	start_ip =3D map__dso_map_ip(map, start->ip);
> +	end_ip =3D map__dso_map_ip(map, end->ip);
> +	if (start_ip > end_ip || start_ip < sym->start || end_ip >=3D sym->end)
> +		return 0;

[Severity: Medium]
Should this use map__map_ip() instead of map__dso_map_ip()?

map__dso_map_ip() unconditionally subtracts map__start(map), whereas
kernel maps (vmlinux, kcore, kallsyms) and BPF/JIT maps use
MAPPING_TYPE__IDENTITY where sym->start and sym->end are raw virtual
addresses.  The range check then fails and silently omits IPC for all
identity-mapped symbols.

> +
> +	if (symbol__annotate(&end->ms, evsel, NULL) < 0)
> +		return 0;

[Severity: Low]
Should this check symbol__annotate(&end->ms, evsel, NULL) !=3D 0?

symbol__annotate() returns positive standard errno values on failure as
well as negative error codes.  If an earlier disassembler backend (such as
objdump or llvm) fails after appending partial lines to notes->src->source
and a fallback backend then returns a positive errno, checking < 0 treats
it as success and computes IPC from the partial disassembly.

> +
> +	notes =3D symbol__annotation(sym);
> +	if (!notes || !notes->src)
> +		return 0;
> +
> +	list_for_each_entry(dl, &notes->src->source, al.node) {
> +		u64 ip;
> +
> +		if (dl->al.offset =3D=3D -1)
> +			continue;
> +
> +		ip =3D sym->start + dl->al.offset;
> +		if (ip < start_ip)
> +			continue;
> +		if (ip > end_ip)
> +			break;
> +		n_insn++;
> +	}

[Severity: Medium]
Does calling symbol__annotate() unconditionally here regress performance
and memory use in plain perf diff --stream (without --asm)?

symbol__annotate() disassembles the entire function instead of just
[start_ip, end_ip], never purges notes->src, and only caches non-empty
results, so every branch in a symbol that fails disassembly (such as
stripped/missing binaries or kernel symbols without vmlinux) repeatedly
re-runs symbol__disassemble() and spawns objdump subprocesses.  Even on
success, notes->src->source is linearly scanned from the start of the
function on every branch entry.

[ ... ]

> +		if (dump_base_asm || dump_pair_asm) {
> +			struct stream_asm_lines sal1 =3D {}, sal2 =3D {};
> +			int max_nr;
> +
> +			if (dump_base_asm &&
> +			    !callchain_list__collect_block_asm(base_chain, base_cnode, &sal1))
> +				dump_base_asm =3D false;
> +			if (dump_pair_asm &&
> +			    !callchain_list__collect_block_asm(pair_chain, pair_cnode, &sal2))
> +				dump_pair_asm =3D false;

[Severity: Medium]
Should a single callchain_list__collect_block_asm() failure disable --asm
for the rest of the chain?

callchain_list__collect_block_asm() returns false whenever grab_bb() fails
for a single block, such as a kernel, vDSO, or JIT frame.  In default
ORDER_CALLEE order, leaf frames appear first, so one unreadable frame
permanently clears dump_base_asm or dump_pair_asm (and dump_asm in
print_stream_callchain()) and suppresses disassembly for all remaining
readable user-space blocks in that chain.

[ ... ]

>  static void callchain_streams_report(struct evsel_streams *es_base,
> -				     struct evsel_streams *es_pair)
> +				     struct evsel_streams *es_pair,
> +				     const struct stream_report_opts *opts)
>  {
>  	struct stream *base_stream;
>  	int i, idx =3D 0;
> =20
> +	if (opts->show_br_cntr)
> +		print_br_cntr_legend(es_base->evsel);

[Severity: Low]
Does this omit the branch counter legend for es_pair->evsel?

evlist__update_br_cntr() now assigns per-evlist abbreviation letters
independently for each file, and es_pair entries are formatted with
es_pair->evsel.  If only es_pair recorded branch counters, no legend is
printed at all; if the two files recorded different branch counter sets,
es_pair's abbreviations will not match the es_base legend.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211051350.2708=
575-1-ak@linux.intel.com?part=3D2
