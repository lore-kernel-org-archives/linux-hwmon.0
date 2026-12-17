Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537078;
	b=OJUlCEqCH/gHG0YsrFHIIGVdaV6n/b5B4E+z/aMbLNVLY2P4jsztj5FzvswBbqYtzMKx
	 W63D2nT3MYAHfMe9vgdOa7DSeG8zT4GODOqSrrtniACJCbtBEzMp2j1tdR0HUUj2J4feS
	 N6zpsewLKGPNQ+Xkc6XKCGBPnWzUjRfga05jRlS89D2exfi4Dlqjj+8DbRa3t1EmP11qO
	 GzFWp8gRJDjf5Y+CojcDpeXd0is2diNWEDLTncgqaGopFHwaN7CL8AKzbWQ0kC3Hkrvdl
	 5mY8R2UJpiHFZPjgdSfHGcdPEmQLltqTbddJnQgyAmLFu/cMWYW0gq3OmFhsKMPM4Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537078;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=ZUvf8GDgSWqc1IGngbneqi6zlOeOkNZjaQvKdKbT0I8=;
	b=0rFxq+IXfTIHgcvKgYYkA+uaMpbDiMdqRpMysHV478pGfqOMDfwdkA5qD3vyMoWF8uyO
	 8cFwku3Pv+6/UhOzakJKZKLX3hesTd2F0xxhO6/nmO2bbmOcaAe/iC+0vdYvEmck6aEsI
	 Yg/Y4/SE+EK1aEQztehK0n2bxfctL5e+EgBkkdO9OM/TxRVo440MZ+3kldk8RTW7LgkO0
	 ysfi0inliJ0EVxUG9FPRdxbDxxpA5OlPu91W8jo//Gkhs1k8E7/QA66edz6HquCgvROQs
	 lP++PWQXL2/DFKQQLtu6mpT2juutWeBjcmmLGp+Fcw6KcogpJK379VED2y7MOrYILbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ymp3LlVp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4FFB606A31D;
	Thu, 17 Dec 2026 19:51:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ymp3LlVp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 786D91F000D9;
	Thu, 17 Dec 2026 19:51:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797537077;
	bh=ZUvf8GDgSWqc1IGngbneqi6zlOeOkNZjaQvKdKbT0I8=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=Ymp3LlVpRO7JxgcxCrqSIXKJUtLYk4aAK+o5WHOHN1GXT5Gr5nvcRzHmEhCVD3kME
	 P9HPRvvqomideQ4o1LdwywtoHSJkCJZVdiT80JdlC5U5nJ1+g2muVOsDUdc399/AB3
	 4WLoju4v6TYIOzWfxxR2ep752/AHKqAQwKQ+fLvDUr0IbtC2owObHlKjEHnNroudN1
	 Ef3/MkszVWGuDP4kAgzjkVVRqy5wvMjZbCOMmvl1h+YaYHf1z/gtdXFdV7ijimSbTR
	 jXPjVnFaj89jyeZXLB6ofjgScIULXmdYwOqOD+79N2UrM268tpkDDO6QCQfq4nuPY+
	 7JvfXjs8ahPhA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FCC5380823D;
	Thu, 17 Dec 2026 19:51:17 +0000 (UTC)
Subject: Re: [GIT PULL] hwmon updates for v7.4-final
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261217155251.2474614-1-linux@roeck-us.net>
References: <20261217155251.2474614-1-linux@roeck-us.net>
X-PR-Tracked-List-Id: <linux-hwmon.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261217155251.2474614-1-linux@roeck-us.net>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git hwmon-for-v7.4-final
X-PR-Tracked-Commit-Id: 50c9c7edca13087158c7df415d27d0582d989c89
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 0278c3a6ad649570436954167db30e18e9338b8b
Message-Id: <179753707609.669018.13472189375439671584.pr-tracker-bot@kernel.org>
Date: Thu, 17 Dec 2026 19:51:16 +0000
To: Guenter Roeck <linux@roeck-us.net>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Thu, 17 Dec 2026 07:52:51 -0800:

> git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git hwmon-for-v7.4-final

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/0278c3a6ad649570436954167db30e18e9338b8b

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
