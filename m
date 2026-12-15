Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797377457;
	b=D2/Q7TFCUlWo88L6itSxxU6NunNuqS8WcX3zAlHP1FIbGBfSLqCEjPbSsSMpqbR2jnOo
	 ToTZFjr2cBKNsOX+0XxMrNeQw+l/UlCpTtWxDwKM9OPo/Qa2wtDMHJqg5ntzrBvBHCnm+
	 q6+cPEPCYkw4ZX/4n1U6knH+Srqm9So5vCsw659blthiMYUkg3gtQG6zkAKWxTPdLix/4
	 XHFUcIQ+e8ZqNBBAVc79f67L0gjVRMEwxPClImsYf59EFGFw+nrCFtkHdMnZzVG0OEaEc
	 UJUOpEXRkEZggWy4foOK8N+AE9eeegT2IQyfTihBZRfplE92TQm7ZU8RR2ZrgTC82iw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377457;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xa0U3HxQbNlYrVwKQ39Ohcf1gckBwdhH9BVFAHUGbNE=;
	b=WMsPQkUlYdLVpKKjkoa3cAieJFnHjfMGsiYBHFRuxwwxOiAaa3QA9aAezietOibsPDY/
	 7syhP8NirYHnGAPj4BgWbSj/l/2PmcDaMo+/Io9/Bp5tvvsYnQmnwTXKzaYyjDPXSk3+c
	 18usKGt7s9keeoMeSswWf60BgZfbFkzxgJ2MEGNr32R8m1iddIGb6Ktqo7DKZH2Y56Sqw
	 A19ammb+vX2zbYM8SBGLpD2k1F7tc0XQe3G018RzAUGD0Jj1sYDxuv7Fbq+zWwgJP7f7b
	 NorWZ4ZSN4vOpxXbOItEEM9b8c9m6WsPWd/eSko+wpAF+A9uzhgm9K+BdjB8bHq/uuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZzwqC+Ht;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5662606A32E;
	Tue, 15 Dec 2026 23:30:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZzwqC+Ht
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797377457;
	b=zN9oaApMZ2/5GfMo4Pt+wWD3Qu6KvI5V6ZOhsfsuu3Nb/9p716EdUIpHL4ENrm/WipIL
	 g4G0BILfCAeliATzEUdhfZPnUFJ57hqk62Yj8kxVoVlCOJSo+IrGprtpPY4T1jsJMtvvE
	 66lElsa6ObElTkiCcyE9HmnLP+7P7NKeZhgWvltuHObGNSIjy4aNKsN75nWfPxOftS5oA
	 7Sjhis5Tms3xWG1zjVXOpl2jKgoJtxa856l0J8slkC59GuQPz3hJZRGwhCKCLqvofYiW4
	 ReQRerG1P3nc/A9UCZS66b9D0b+ETblKr1dQAvmU8EvsbtglVIrEzXcyg9xFF65WaFA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797377457;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xa0U3HxQbNlYrVwKQ39Ohcf1gckBwdhH9BVFAHUGbNE=;
	b=ozysb4ERJmVIM/pFZByBfojcGaVfdKgTkuf9WaBi1KkJP+RnORziDmK5+s1leVdheD6u
	 Phv8745MAp9/cATJRp32b9lWAzJ3/LzQpWCvPqPi3D054A02l5XEGNiZsu7CW44pjXGlU
	 bNGaBHwMTVAoVzxsrhLyBztxoyCIotNg+oNuDdfW5g5AjsM1/1woKiwlHNj7PA/HNZzzT
	 p84rcWNkdkDEZTp/IUPEfndQGrJph5tx1U2kcB0Zsr6JOTmj1vfxPNaxuJFnPU7YuI/m9
	 OKH0w/qD1s+D1T6biO1LolvV/T1kzz56CWSu4B1ycJLDgH0yQmc+VS6vkyCokiKOzOw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 25B731F01567;
	Tue, 15 Dec 2026 23:30:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377457;
	bh=xa0U3HxQbNlYrVwKQ39Ohcf1gckBwdhH9BVFAHUGbNE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZzwqC+HtN/mEMxg6zjuRllJ6cgDQaKDU6dy9nop/1JDCUEsUKkIzF4aoJ4QfsOnWL
	 IYMoLBydPWXGodJb7OjQU7uT+RPRDIIgEutA6EZoSk38Tk+R4GWehrYRQBfnQ+wUs4
	 QbPa+YNCee8pfuSzU3KrnxEHQ28RJT6kTOE2em6mEci73pvi1oICLFoUd3mIHGfFPp
	 zl+7qB9lJkrNME48Z2yVntVV2e2t/nyGdqOh7co8mqoNoHdiqU6gWZRNHZSgCzXa3U
	 6ILcAgWgZWe/VZWc61byixa63j/lKOWGDaHGOqGWdbbnzcmMqfvoYQ3CjvEemy0hzz
	 XQupBGgYqIsTw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A3513543D7;
	Tue, 15 Dec 2026 23:30:56 +0000 (UTC)
From: Colton Pawielski via B4 Relay <devnull+colton.pawielski.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 23:30:59 +0000
Subject: [PATCH 4/6] sh: fpu: Keep the sticky FPSCR flags across an
 emulated instruction
X-Mailing-List: linux-sh@vger.kernel.org
List-Id: <linux-sh.vger.kernel.org>
List-Post: <mailto:linux-sh@vger.kernel.org>
List-Help: <mailto:linux-sh+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sh+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sh+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sh+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-upstream-sh-fpu-emu-v1-4-1700e70bfe12@gmail.com>
References: <20261215-upstream-sh-fpu-emu-v1-0-1700e70bfe12@gmail.com>
In-Reply-To: <20261215-upstream-sh-fpu-emu-v1-0-1700e70bfe12@gmail.com>
To: linux-sh@vger.kernel.org
Cc: Yoshinori Sato <ysato@users.sourceforge.jp>, 
 Rich Felker <dalias@libc.org>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 Colton Pawielski <colton.pawielski@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797377455; l=1999;
 i=colton.pawielski@gmail.com; s=20261021; h=from:subject:message-id;
 bh=oxnldtkb1Ay8ZVPSBjAO0gRowHh1/30Oz/jE1VIE2Hw=;
 b=9Dqu6XMGglB4knYAp4jhKaZcdxlG3RZTPOPeDtaQ5nIJv+9AU3nt+aeC5wUb9nn0AoGA6YuLo
 Nn5TaEaXcMFCzfvwyPeIPvQyystePp98UsR2k4COdKle8jateHOiK3f
X-Developer-Key: i=colton.pawielski@gmail.com; a=ed25519;
 pk=QFoKkkRiV70QY509+evUr/DtmgPqjU3fLV0TaScMuE4=
X-Endpoint-Received: by B4 Relay for colton.pawielski@gmail.com/20261021
 with auth_id=1266
X-Original-From: Colton Pawielski <colton.pawielski@gmail.com>
Reply-To: colton.pawielski@gmail.com
Content-Transfer-Encoding: 7bit

From: Colton Pawielski <colton.pawielski@gmail.com>

After emulating an instruction, the SH-4 FPU error handler clears both
the cause and the flag fields of the saved FPSCR and then sets them to
the exceptions of the emulated instruction alone. The flag field is
the sticky IEEE 754 status, which the FPU only ever sets and which
software clears explicitly (feclearexcept()). Clearing it loses every
exception raised before the emulated instruction: a program that
checks fetestexcept() after a computation misses an earlier overflow
or invalid operation if a subnormal operand came along later.

Clear only the cause field, and OR the new exceptions into the flags,
as the FPU does for the instructions it executes itself.

Tested on an SH7751R (I-O DATA LANDISK): with all FPSCR flags set
beforehand, emulated fadd, fsub, fmul and fdiv with subnormal operands
now leave them set, matching QEMU's SH-4 FPU; before, they were
cleared.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Colton Pawielski <colton.pawielski@gmail.com>
---
 arch/sh/kernel/cpu/sh4/fpu.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/arch/sh/kernel/cpu/sh4/fpu.c b/arch/sh/kernel/cpu/sh4/fpu.c
index e488cd5f2362bb5c723c1d828e34ab668aaee321..c0e9956113c541a437dae0e9e666c178557a8054 100644
--- a/arch/sh/kernel/cpu/sh4/fpu.c
+++ b/arch/sh/kernel/cpu/sh4/fpu.c
@@ -406,11 +406,9 @@ BUILD_TRAP_HANDLER(fpu_error)
 	__unlazy_fpu(tsk, regs);
 	fpu_exception_flags = 0;
 	if (ieee_fpe_handler(regs)) {
-		tsk->thread.xstate->hardfpu.fpscr &=
-		    ~(FPSCR_CAUSE_MASK | FPSCR_FLAG_MASK);
+		tsk->thread.xstate->hardfpu.fpscr &= ~FPSCR_CAUSE_MASK;
 		tsk->thread.xstate->hardfpu.fpscr |= fpu_exception_flags;
-		/* Set the FPSCR flag as well as cause bits - simply
-		 * replicate the cause */
+		/* Accumulate the new causes in the sticky flag bits */
 		tsk->thread.xstate->hardfpu.fpscr |= (fpu_exception_flags >> 10);
 		grab_fpu(regs);
 		restore_fpu(tsk);

-- 
2.47.3


