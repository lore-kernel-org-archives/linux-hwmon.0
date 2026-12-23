Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798059301;
	b=2sw2nxxuSfgburXfm/ID42+bHDQeb3sT2+pokmUPpP8CfpO5zA+nDFuqeWt9mKdScopr
	 GSLKP5RbrfwGl5HDor+wd4VNY1m5YkA1T1J+miEXj0PVqvckPhGaieDWfZ3kB9csXm7oM
	 AH8Fz+1/uiWKEss6+dwsFIC7PET8Av1jfuRTEJ73xseAf5uqYZT8gKtWqV6HhtHtiW/rW
	 ZItOwysCR8MTGJm/KA/5VLYWQ1leuwZTTAUZnsqwpMD2hCUm7zJtj2KxgcsKMcdai1n8R
	 U7jyzw9kG059YV0CF4UlhI+PYsF+hjocakl6Wyee0VO5oeTRIU1EJJjwEB0GvBNd3Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798059301;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=irpGzwAZ1e6UPTJZof6/JVnIxTesDQWlti3p7/vB13s=;
	b=EJ6eQddwTciL7p3AsncAB4R/QQgxKDNAdsDvDW9nw95QJar6w6frivedoiRH4Rk1V3LQ
	 un2sMc4aH7Pv4n1fXTpmvHHhQh2YOxhF8DLZN63nlhrxJqn19GRPe9Ic1f06+BhjK3MCd
	 CTvIzF+LEY9dIwl89o+eS3nU1xxr5qY0NhGeKSgp8ON8JYjBFjhp5YCuOp5zzPPK2PG/B
	 cIKj6Nt+HmrDnV3/v7owAjzIKyijDLshTcACOgpvnv1KAq2++SMSJfeBUQxO4FpexzVqC
	 k+pn0qhlBfCgft5B/MWuK3btCnJGwMVirONj+O4kBKLVFn6sPQxKnU1qMf9Sa2XeXuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DlN66uvE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE4A2606A31A
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 20:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DlN66uvE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6958D1F000D9;
	Wed, 23 Dec 2026 20:55:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798059300;
	bh=irpGzwAZ1e6UPTJZof6/JVnIxTesDQWlti3p7/vB13s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DlN66uvESQK/3WBhrFqpGgtPoZzndInJ1VdRKDE7yYNJnRqzNuuQHw/t+r52oHQkK
	 tkGTpi04w8ujzU6TmFQTY7ibNrpgAJsLk7cUA+eHBYHRN/0OD2WK1sn1dKoA8kJFdt
	 SxWtuLkPFBwf498y3/C8O68uXW9CrQihDwXC7P07E1dgA8LD01fSguyKbiehqnlZ4x
	 DbxbW+nR+hg+UTK2SL/E3Ga4tSy60LMsYsUj+7yHOwCfyw5vtd23GTY6dmqnVRX199
	 3TM27mZSL9pANQ2lwPEJMX3SfbOsCfytpFIYYju+qry+BlmVRXi3w6hwc8hJXQHxjs
	 pRg8GzaTttY/w==
Message-ID: <sashiko-outbox-286591@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/9] hwmon: (it87) Add IT8696E support, MMIO, and fan
 control fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brian Mak" <brian@bmak.me>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261223202922.1968227-1-brian@bmak.me>
References: <20261223202922.1968227-1-brian@bmak.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 20:54:59 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 2, 3, and 5-8: no issues found.
- Patch 1 ("hwmon: (it87) Restore start pwm value when leaving m..."): 1
  potential issue (1 Medium)
- Patch 4 ("hwmon: (it87) Fix in5 and in6 limits on IT8696E"): 2
  potential issues (2 Low)
- Patch 9 ("hwmon: (it87) Restore limits and settings after resume"): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1, 4, and
9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223202922.1968=
227-1-brian@bmak.me
