Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797377457;
	b=QrzhEfaI3E5/PYBs013kI4ruL4TgRGEq9Sty+0oSGYZiJEc7cGVpsSc5A9ytCBXru7+G
	 h5ek9sQgngBwyRe2KvtBrf5dlS9pub6Qpd5XSCO44BgDr/00z+9wDgXd3l/qLsL5Mxk66
	 4j44HQ/S12dyPdsZ4B2+4liCX0OdrN0Q4PXqJJVT3obofVJd8tAczSoim4cqvDY7E06tl
	 o5WxYUy1fZC1p6muovvqNSZ22jRzJHi0r4XF0im1EF6UWhYPj/lM0WJTwF7VurRk/ESMI
	 l6BoTO0KCr28qlZ6XOdU0GRgE3beDvSfFnb7lZSEEDPQJdFmLSMiGGcJVvEZFrbYQrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377457;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=jPKBpMlRZkwfLHDGjqu2H2z0NfJbecQZRQ5c6DtjCO4=;
	b=0tzdeK1ztehjbag8HPCx1fMBOKXUw9jNtIS5UqdScUGCX3vuqeNYadBseh2KeDXTWJid
	 8ov+DvKCjhmmTLGcTNDFUksZbgpF5F/d8Nchw4Nc4YPEO8MtIIBmmBg+ROHEcPWNI0fIT
	 t9qk6gpRspQDuIU5NIKJN1bIncsoyNfnnUQOoumMm4rLOL9AHLPf59pH/SxHIuvIWe0U1
	 Fm1QaEBIo8SOGqMC5de/Jz2JZxkPPfeWFqOcaXECA9vNel72ej+Ty6HvHxLF9Uvi9wnN4
	 dwvy9ulUGXxJ5nbTcZnFLanNXjV6H+XChgqN7XGgF49GP6F/V/WSIbYXCNR8bQchYHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dE14wfgs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B433606A31F;
	Tue, 15 Dec 2026 23:30:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dE14wfgs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797377457;
	b=TrNu6Iyeb+HnooyvVyLclTyo9PCBqjRYNM1rBv/GXkU6o5fvc51uo8AgvS9Go7zcajKc
	 05Z8vOl6YPQ2gstvbBZ5Hu7vMB+/g9tjoSXj3wyTXtTXzLAoDIRo3uPgp70qZ4eddug8z
	 unPOKx1Cftk0knkcsfv+2Lp/NeIpo2Yr8c8moysQgXnkvBgZ8Y5689xFIoM6AhEC1qxwc
	 3s7uT65CAZ+D1purasTmh+vQU/RhKwpvRZYeN3/My76d1rY6/Vy+nNTFeS1FZ8mKn43ko
	 ytvJObutNIGw2kihn16yC3HRaqIdEIscsPi10HsPn021dpSr2rjLOYzQVNuXY4GY32w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797377457;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=jPKBpMlRZkwfLHDGjqu2H2z0NfJbecQZRQ5c6DtjCO4=;
	b=TpLPZNUeNLo2VZNilibwxkirnEdSC47Ag3F5wUF38JtjHVlgvh90SXw6qJlLdVyw8HOG
	 OW30fseUSqb3ebSls+1Njko+Ec3PuaU9fEbrOxtb55af7n4mTWMfgQyi37xbt1T2XVuJ3
	 BcSMBRNBsQDfTmwNzSFrEQSWp2mo4831xOhtsrqwyrgWUF1Ed4rwr0qdfNN2Qpd5NYzvV
	 SlKupcLcPv4DrevmRbcnTP8ADnByO09ig7zHv2RQVNQrfCfrVp/azMc7Dbl0C0Mt9PcUT
	 MYibbCfNVUcHxz76bAf6pmq4+3De6kZCPGvdLOk57TqzYmyG14J7j+746XaK9hs0gRw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 424EC1F00936;
	Tue, 15 Dec 2026 23:30:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377456;
	bh=jPKBpMlRZkwfLHDGjqu2H2z0NfJbecQZRQ5c6DtjCO4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=dE14wfgseTP/1i2lvVxRDGEviQwx5KGW9liQhhubDYxcDubUNwy1pi/mu9e5abhpB
	 TzOC3tUWSb8JGB7hC7tMYsmm2/E3U8aqqv9IxThi4ZOFiPYeU6UWqP5LIqAJCJjYMF
	 fxL6pdNoPOYAXuXYKXILPVZx6SjvzK2j1Q1LAEUcpB8fhFA1+q844Dxer2RQwilZZy
	 e9jKjd8yBUeukc0KikULriI3z+YKmUOkt46roVRQeT3cXsNKhcG0rCySMP+l0rdQHp
	 wICphG21qKELU9V8bxRpDj7i1B96np96DKq4w5dXxAiMgeVnG0d8NdmmgDuwMAiFRY
	 h+QpWo2/VJ8oA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 99B83543CB;
	Tue, 15 Dec 2026 23:30:55 +0000 (UTC)
From: Colton Pawielski via B4 Relay <devnull+colton.pawielski.gmail.com@kernel.org>
Subject: [PATCH 0/6] sh: fpu: Fix SH-4 FPU error emulation
Date: Tue, 15 Dec 2026 23:30:55 +0000
Message-Id: <20261215-upstream-sh-fpu-emu-v1-0-1700e70bfe12@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAK/NIWsC/x3MQQ5AMBBG4avIrE3SVpC4ilg0/JgFmo6KRNxdY
 /kt3ntIEQVKXfFQxCUqx55hy4LG1e8LWKZscsY11tmaU9Azwm+sK88hMbbElWkN4NsGVU25DBG
 z3P+1H973AxAUbixlAAAA
X-Change-ID: 20261215-upstream-sh-fpu-emu-3070eea76e35
To: linux-sh@vger.kernel.org
Cc: Yoshinori Sato <ysato@users.sourceforge.jp>, 
 Rich Felker <dalias@libc.org>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 Colton Pawielski <colton.pawielski@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797377455; l=5967;
 i=colton.pawielski@gmail.com; s=20261021; h=from:subject:message-id;
 bh=RAlnYnnWj1nSJ9xBc1auYgUKVUECnT0wrTOAYswJbjM=;
 b=PBh2Gr2PryFIK1nUWaFHPkg6gm7hpoUDFElTdB6E3Lc563aoWhlAi6+hFCEv4ro2J03KxTxIO
 4fSeFggx4iyCGwKeUabXvBkAl6TnGIUBWhMNC3PncrHXNcaeCMov7kl
X-Developer-Key: i=colton.pawielski@gmail.com; a=ed25519;
 pk=QFoKkkRiV70QY509+evUr/DtmgPqjU3fLV0TaScMuE4=
X-Endpoint-Received: by B4 Relay for colton.pawielski@gmail.com/20261021
 with auth_id=1266
X-Original-From: Colton Pawielski <colton.pawielski@gmail.com>
Reply-To: colton.pawielski@gmail.com

With FPSCR.DN = 0, as glibc runs the FPU, an SH-4 FPU instruction with
a subnormal operand raises the FPU error exception, and
ieee_fpe_handler() emulates the instruction. This series fixes what
goes wrong there:

1. fcnvds DRm,FPUL decodes DRm with a 3-bit mask, so for DR8..DR14 the
   handler looks at DR0..DR6. Depending on what that register holds,
   the task gets SIGFPE, or FPUL and the flags come out wrong.

2. fmul of a subnormal and an infinity raises overflow and inexact,
   and would return the largest finite number in round-to-zero mode
   once patch 3 is applied, instead of an exact infinity.

3. The emulation reads the rounding mode from FPSCR bits 21:20 (FR and
   SZ) instead of RM in bits 1:0, so it always rounds to nearest. In
   round-to-zero mode, inexact emulated results are often one ulp too
   large.

4. The handler clears the sticky FPSCR flags after emulating, losing
   every exception raised earlier.

5. The check for enabled exceptions compares the enable bits with the
   wrong cause bits, so an exception raised by the emulation never
   delivers SIGFPE, even when the task enabled its trap.

6. fsqrt is not emulated at all, so fsqrt of a subnormal kills the
   task with SIGFPE, in single and double precision.

None of this shows up under QEMU: its SH-4 model never raises the FPU
error exception and computes subnormal results directly, so this code
only runs on real hardware. That also makes QEMU a useful reference:
for every case below that the FPU handles itself (no emulation), the
hardware and QEMU agree.

Patches 1-5 are fixes for stable; patch 6 adds emulation that never
existed. Single-precision fmac with a subnormal operand is not emulated
either and still raises SIGFPE; this series does not address it. The
emulation also leaves the FPU error cause bit set in FPSCR after an
emulated instruction; that is unchanged.

Testing, on an SH7751R (I-O DATA LANDISK) with v7.4-rc6+
(e1a93c191830) plus this series:

- The reproducers below raise SIGFPE before the series and give the
  expected results after it.
- fcnvds of a subnormal from each of DR0..DR14 gives +0.0 in FPUL with
  the inexact and underflow flags set.
- fsqrt was compared bit for bit with the hardware fsqrt of the same
  operand scaled exactly into the normal range, for all 2^23-1 single
  precision subnormals and 1,000,000 random double precision
  subnormals: no mismatches.
- The same static binaries were run on the board and under qemu-sh4
  (QEMU 10.0.13), and the results, IEEE flags and signals compared:
  - 2000 random subnormal operands each of fadd, fsub, fmul, fdiv
    (single and double), fcnvds, fcnvsd and fsqrt, in both rounding
    modes: 56000 cases, no mismatches (5814 before patch 3);
  - fadd, fsub, fmul and fdiv of subnormals with 0, -0, +-inf, NaNs,
    the largest and smallest normals and other subnormals, both
    orders, both rounding modes, with the flags clear and all set
    beforehand: 5120 cases, no mismatches (2280 before the series).
- With feenableexcept(), emulated instructions raising inexact,
  underflow, overflow, invalid and divide-by-zero deliver SIGFPE (the
  first three did not before patch 5), and one raising no enabled
  exception does not.
- An emulated fsqrt or fcnvds in the delay slot of bra, bsr, jmp, jsr,
  rts, braf, bsrf, bt/s and bf/s (taken and not taken) gives the right
  result and continues at the right place.

The bugs were reproduced and the fixes written with the help of an AI
coding assistant (Claude). I have reviewed the changes, and the testing
above was run on the hardware.

fcnvds reproducer (gcc -O2), "./a.out 0 3ff0000000000000":
before: Floating point exception
after:  other in dr0=3ff0000000000000: ok 0 fpscr 000a300c

  #include <stdio.h>
  #include <stdlib.h>
  #include <string.h>
  static unsigned fpscr(void) { unsigned v; __asm__ volatile("sts fpscr, %0" : "=r"(v)); return v; }
  static double mk(unsigned long long b) { double d; memcpy(&d, &b, 8); return d; }
  int main(int argc, char** argv) {
    double sub = mk(1), other = mk(strtoull(argv[2], 0, 16));
    float f;
    int k = atoi(argv[1]);
    register double r8 __asm__("dr8") = sub;
    if (k == 0) { register double o __asm__("dr0") = other; __asm__ volatile("fcnvds dr8, fpul\n\tfsts fpul, %0" : "=f"(f) : "d"(r8), "d"(o) : "fpul"); }
    if (k == 2) { register double o __asm__("dr2") = other; __asm__ volatile("fcnvds dr8, fpul\n\tfsts fpul, %0" : "=f"(f) : "d"(r8), "d"(o) : "fpul"); }
    printf("other in dr%d=%s: ok %g fpscr %08x\n", k, argv[2], f, fpscr());
    return 0;
  }

fsqrt reproducer (gcc -O2):
before: Floating point exception
after:  fsqrt ok 2.22276e-162

  #include <stdio.h>
  #include <string.h>
  int main(void) {
    volatile double d; unsigned long long b = 1; memcpy((void*)&d, &b, 8);
    double x = d, r;
    __asm__ volatile("fsqrt %0" : "=d"(r) : "0"(x));   /* PR=1: fsqrt DRn */
    printf("fsqrt ok %g\n", r);
    return 0;
  }

Signed-off-by: Colton Pawielski <colton.pawielski@gmail.com>
---
Colton Pawielski (6):
      sh: fpu: Decode the source register of fcnvds correctly
      sh: fpu: Return an exact infinity from float32_mul() and float64_mul()
      sh: fpu: Take the rounding mode from FPSCR.RM
      sh: fpu: Keep the sticky FPSCR flags across an emulated instruction
      sh: fpu: Signal enabled exceptions raised by an emulated instruction
      sh: fpu: Emulate fsqrt with a subnormal operand

 arch/sh/include/cpu-sh4/cpu/fpu.h  |   2 +-
 arch/sh/kernel/cpu/sh4/fpu.c       |  46 ++++++++--
 arch/sh/kernel/cpu/sh4/softfloat.c | 169 ++++++++++++++++++++++++++++++++++++-
 3 files changed, 205 insertions(+), 12 deletions(-)
---
base-commit: e1a93c1918306748a44cba93fdb3acc0cbfc2c68
change-id: 20261215-upstream-sh-fpu-emu-3070eea76e35

Best regards,
-- 
Colton Pawielski <colton.pawielski@gmail.com>


