Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797377458;
	b=Uxa3Q+/5biABRNEHO6FiiR5kdSP1VKX+V+YKBZdp1MfWvkmQfOaSwfGdRmrexv+rNXGd
	 +87mrBHcPRT7Qwao6+1AhHh2AM0wcnW64oiY7ydv93y1mnBv1+93rFaC65Xihn8fu1nMF
	 byRDyQ52J833TEMqga7DJqlQGcmi++zSFonzety9u3mPxb8p3Ma9UicWvMJeFdZT9cjwo
	 lOqbd0HW6NEnTgTH4KvOcbcwfDd9igiKdUKwcdSlo/XyDa+3TR5718yE25wiYCQSGuo3r
	 qMW58XcHP6yEFtiYBQEzdMSvd9+LVXvxhMiZbD8qC1JS/lZ9UuRbBw+7vq3E1XwJkuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377458;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=C92bc4EG48MMb8m9C7BCHx8Iq0cmgCuj39/ghMSSuBY=;
	b=0o0OhvFbfaGIA+QSGtDrtSq9El5EP6sW5fXg1557vuXgfudXMbewAfiE9UpMsNUiDl4a
	 pi/T76Vv9Prt14QgEkWMvkgtIS6e15UVyqb/Vnv7rBO7lOdQOAjGv3nGQdZw3aAqfIhwu
	 E7vB81KBD88iVxzviJ5HHXZwvjIkDfHVzcnGy0kUI1RE6leT25xHaMsWZ9BsOA8DShQZB
	 ssCnDnRGEN0eNkrJ6L78hy/IsjMUjQpY8j+omMP2iJzbK1LoIr6EnHi1bfjB7JM9wcKCJ
	 /Yw8y3/KE2x2mKjv0nmJrYVTpRfYISngHdaNoGwmJbYWQnTO9HxxdDhnzWUGEoVa2Fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNfCYv8r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A56A606A334;
	Tue, 15 Dec 2026 23:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNfCYv8r
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797377458;
	b=PQuCq90W/7a5eOVTQ39T9mV0JDFZmGYM+95LqVZRTRoktKJwFS4Z111cmjyNkivUJp4H
	 c/bVZGUGOa41xSA1cbm+useLL+ZMledkidosJuZ0xFZM0mBsBR3QSAycxHLKY+loNpk4c
	 Kz4pJm2b1sM0Pi1qz4w4zAiwHw/YD9TFZJvPPbW+4pUrZAauQ9bGpwXfuK23b8uCIOpkh
	 Zn6CUwMPTqrzXS6s+QApjea2Lzu1jj3O9jFMnygyRiNKgVI8vDJxncsphXiIw2uVqsw3/
	 QYpSHwCKBCAvgfY8W5iP3AlLHRiWUA4fLOwRAcdEVCD+Fj7xfCy/lNF/Of4s04HLtBQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797377458;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=C92bc4EG48MMb8m9C7BCHx8Iq0cmgCuj39/ghMSSuBY=;
	b=YBnHkaf125+M7JAVhiR4+BxV48ZvLlYR5DMI7FoSGX1KjtmaEhyhazKxnbsm73Wwdrrt
	 BhHqz5r1Pwvvi5S+5HUzud1skx+DFitlQe7mkmM6pyO+CiynplaxBeroJ27juZLKL6Xfh
	 CNaIMttd6psmGNs1flS86UQ4dy11jJavVJ2x9oVYeHljXnq11cIBDyIzvSj3l3zLNy8+o
	 hkd/cjssX5GRc+dL0VR+B8nodByNVJBh+24hC7Weo1mPNk9wE8bIvIFw+j+k/oSC11T4r
	 H1np/DTVNyDp5Bb3dAFbYa+D3HmSEis1qwqnEamiQnI6xL5DiF4H0octO8n6OpQbOBw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 848681F01568;
	Tue, 15 Dec 2026 23:30:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377458;
	bh=C92bc4EG48MMb8m9C7BCHx8Iq0cmgCuj39/ghMSSuBY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jNfCYv8rNcbPsOnUuw7GtN0JvrBDkyLAyun98sOrgFRiguZ+z6NsLqYT10/SGuBlk
	 gYlPrm8EMwN4h6YzD8Nmbv8CCnjHfsGBhBp4JSEkC4QDmYGzAhRuPROA8wYuoPj61C
	 b1t3pqwOB6n42zGgbEIuNzpePfvW113PvHdvXliTpPstL0XLZU54Ue/yvH8cZOy4Lf
	 8NY2DziGVWO44EdkkCqby8uulXC1MafWX5wMsklL/EhKO3J210usDM/jcyswchLhz6
	 PM4dwqHm652v2tMWa1AJkZRvANcWboe/2pKN1iS7hvGPIc/nzPpO5byhz00WYnbR4v
	 FgnjAZFEks5QQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D7F39543DB;
	Tue, 15 Dec 2026 23:30:56 +0000 (UTC)
From: Colton Pawielski via B4 Relay <devnull+colton.pawielski.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 23:31:00 +0000
Subject: [PATCH 5/6] sh: fpu: Signal enabled exceptions raised by an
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
Message-Id: <20261215-upstream-sh-fpu-emu-v1-5-1700e70bfe12@gmail.com>
References: <20261215-upstream-sh-fpu-emu-v1-0-1700e70bfe12@gmail.com>
In-Reply-To: <20261215-upstream-sh-fpu-emu-v1-0-1700e70bfe12@gmail.com>
To: linux-sh@vger.kernel.org
Cc: Yoshinori Sato <ysato@users.sourceforge.jp>, 
 Rich Felker <dalias@libc.org>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 Colton Pawielski <colton.pawielski@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797377455; l=1933;
 i=colton.pawielski@gmail.com; s=20261021; h=from:subject:message-id;
 bh=IHaQzRWKboKIMVtqnD+Px2CFLealJSe8zr90z5RtgSY=;
 b=glNjzRWjj/S2yexhJ+hMvlDudQstXvkSHj73uD+A4jv9kSineRkP5XJxywgySxvxqW7oTATDe
 knQdbBf5ZlvAw3Mp/VhrNJpGDkyexbBLigXJo2SOa4mbFUzeCTbYDbC
X-Developer-Key: i=colton.pawielski@gmail.com; a=ed25519;
 pk=QFoKkkRiV70QY509+evUr/DtmgPqjU3fLV0TaScMuE4=
X-Endpoint-Received: by B4 Relay for colton.pawielski@gmail.com/20261021
 with auth_id=1266
X-Original-From: Colton Pawielski <colton.pawielski@gmail.com>
Reply-To: colton.pawielski@gmail.com
Content-Transfer-Encoding: 7bit

From: Colton Pawielski <colton.pawielski@gmail.com>

When an emulated instruction raises an IEEE exception whose trap the
task has enabled in FPSCR, the SH-4 FPU error handler is meant to send
SIGFPE. It checks for that with

	((fpscr & FPSCR_ENABLE_MASK) >> 7) & (fpu_exception_flags >> 2)

The enable bits (FPSCR bits 11:7) shift down to bits 4:0, but
fpu_exception_flags holds cause bits (FPSCR bits 16:12), which a shift
by 2 moves to bits 14:10. The two never overlap, so no exception the
emulation raises is ever signalled: with feenableexcept(FE_INEXACT),
FE_UNDERFLOW or FE_OVERFLOW, an emulated instruction with a subnormal
operand silently sets the flag, while the same exception from an
instruction the FPU executes itself delivers SIGFPE.

Shift the cause bits by 12 so they line up with the enable bits.

Tested on an SH7751R (I-O DATA LANDISK): with the trap enabled, 1.0 +
a subnormal (inexact), a subnormal double converted to float
(underflow) and 1.0 / a subnormal (overflow) now raise SIGFPE, as the
FPU does for the same exceptions on normal operands; an emulated
instruction that raises no enabled exception still does not.

Fixes: c8c0a1aba9fa ("sh: Support denormalization on SH-4 FPU.")
Cc: stable@vger.kernel.org
Signed-off-by: Colton Pawielski <colton.pawielski@gmail.com>
---
 arch/sh/kernel/cpu/sh4/fpu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/sh/kernel/cpu/sh4/fpu.c b/arch/sh/kernel/cpu/sh4/fpu.c
index c0e9956113c541a437dae0e9e666c178557a8054..1eaa517d98b46838381306e502def3706ee6c05f 100644
--- a/arch/sh/kernel/cpu/sh4/fpu.c
+++ b/arch/sh/kernel/cpu/sh4/fpu.c
@@ -414,7 +414,7 @@ BUILD_TRAP_HANDLER(fpu_error)
 		restore_fpu(tsk);
 		task_thread_info(tsk)->status |= TS_USEDFPU;
 		if ((((tsk->thread.xstate->hardfpu.fpscr & FPSCR_ENABLE_MASK) >> 7) &
-		     (fpu_exception_flags >> 2)) == 0) {
+		     (fpu_exception_flags >> 12)) == 0) {
 			return;
 		}
 	}

-- 
2.47.3


